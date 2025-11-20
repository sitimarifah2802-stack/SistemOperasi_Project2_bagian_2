#!/bin/bash
# ____ KONFIGURASI _____

SOURCE_DIR="source_files"
BACKUP_DIR="backup"
LOG_FILE="logs/backup.log"
TIMESTAMP=$(date + "%Y-%m-%d_H%-%M-%S")
BACKUP_NAME="backup_$TIMESTAMP.tar.gz"
echo "==== Backup dijalankan pada $TIMESTAMP ====" >> $LOG_FILE

#1. MENCARI FILE BERDASARKAN EKSTENSI DAN TANGGAL MODIFIKASI
FILES=$(find "SOURCE_DIR" -name "*.txt" -o -name "*.pdf" -mtime -1)

if [ -z "$FILES" ]; then
echo "Tidak ada file yang memenuhi kriteria." >> $LOG_FILE
echo "Backup gagal: tidal ada file ditemukan"
exit 1
fi

#2.Kompress file
tar -czf "$BACKUP_DIR/$BACKUP_NAME" $FILES 2>> $LOG_FILE

#3. Cek prosess
if [ $? -eq 0 ]; then
echo " Backup berhasil: $BACKUP_NAME" >> $LOG_FILE
echo "Backup berhasil"
else
echo "Backup gagal saat prosess kompress." >> $LOG_FILE
echo "Backupp gagal"
exit 1
fi
