From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zstd: migrate to pyproject
Date: Sat, 12 Dec 2026 11:14:05 +0000
Message-ID: <531451.c7650552641@nixpkgs.nixlore.dev>
In-Reply-To: <531451@nixpkgs.nixlore.dev>
References: <531451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531451#issuecomment-7650552641
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diffoscope of `python314Pakcages.zstd` (CA):
```diff
--- /nix/store/kf9kcjvz2x1lz4mj8gi4wdxpw008ya19-python3.14-zstd-1.5.7.3
+++ /nix/store/dwgkmb0ikm8vg31irh3ywj47zllsskyh-python3.14-zstd-1.5.7.3
│   --- /nix/store/kf9kcjvz2x1lz4mj8gi4wdxpw008ya19-python3.14-zstd-1.5.7.3/lib
├── +++ /nix/store/dwgkmb0ikm8vg31irh3ywj47zllsskyh-python3.14-zstd-1.5.7.3/lib
│ │   --- /nix/store/kf9kcjvz2x1lz4mj8gi4wdxpw008ya19-python3.14-zstd-1.5.7.3/lib/python3.14
│ ├── +++ /nix/store/dwgkmb0ikm8vg31irh3ywj47zllsskyh-python3.14-zstd-1.5.7.3/lib/python3.14
│ │ │   --- /nix/store/kf9kcjvz2x1lz4mj8gi4wdxpw008ya19-python3.14-zstd-1.5.7.3/lib/python3.14/site-packages
│ │ ├── +++ /nix/store/dwgkmb0ikm8vg31irh3ywj47zllsskyh-python3.14-zstd-1.5.7.3/lib/python3.14/site-packages
│ │ │ │   --- /nix/store/kf9kcjvz2x1lz4mj8gi4wdxpw008ya19-python3.14-zstd-1.5.7.3/lib/python3.14/site-packages/zstd-1.5.7.3.dist-info
│ │ │ ├── +++ /nix/store/dwgkmb0ikm8vg31irh3ywj47zllsskyh-python3.14-zstd-1.5.7.3/lib/python3.14/site-packages/zstd-1.5.7.3.dist-info
│ │ │ │ │   --- /nix/store/kf9kcjvz2x1lz4mj8gi4wdxpw008ya19-python3.14-zstd-1.5.7.3/lib/python3.14/site-packages/zstd-1.5.7.3.dist-info/RECORD
│ │ │ │ ├── +++ /nix/store/dwgkmb0ikm8vg31irh3ywj47zllsskyh-python3.14-zstd-1.5.7.3/lib/python3.14/site-packages/zstd-1.5.7.3.dist-info/RECORD
│ │ │ │ │ @@ -1,6 +1,6 @@
│ │ │ │ │  zstd-1.5.7.3.dist-info/METADATA,sha256=L1FzGYQ-po0i_5uLMzYSGsDCFR6utH-nZGEsJCgpUm0,29487
│ │ │ │ │  zstd-1.5.7.3.dist-info/RECORD,,
│ │ │ │ │  zstd-1.5.7.3.dist-info/WHEEL,sha256=sKJkxx9kzGnS2AMgqhPd2mLAXHg9xh02rMSdVE3hE9A,104
│ │ │ │ │  zstd-1.5.7.3.dist-info/licenses/LICENSE,sha256=A_byUM9rQx6EXwW0ZpyOoWagiM-m96eBsAQlTo2z6iw,1320
│ │ │ │ │  zstd-1.5.7.3.dist-info/top_level.txt,sha256=DhQX04hbm3dWgbCywpue8ejkkSuxZjpZGkVlo8ca-jM,5
│ │ │ │ │ -zstd.cpython-314-x86_64-linux-gnu.so,sha256=vsKSnmIxizMQ-QJGmZZZXzADoVQnGnOljFKckJwDIfQ,76160
│ │ │ │ │ +zstd.cpython-314-x86_64-linux-gnu.so,sha256=bCAaTQZt87L-dMYvt8VRFp2vTBFXDwPbHdbhtWWAjgs,76160
```
diffoscope of `python314Packages.zstd.dist`:
```diff
--- old-dist
+++ new-dist
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 72        	Blocks: 8          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-12-12 11:09:00.985358006 +0000
│ +Modify: 2026-12-12 11:08:45.224814377 +0000
│   --- old-dist/zstd-1.5.7.3-cp314-cp314-linux_x86_64.whl
├── +++ new-dist/zstd-1.5.7.3-cp314-cp314-linux_x86_64.whl
│ ├── zipinfo {}
│ │ @@ -1,8 +1,8 @@
│ │ -Zip file size: 38575 bytes, number of entries: 6
│ │ +Zip file size: 38566 bytes, number of entries: 6
│ │  -rwxr-xr-x  2.0 unx    76160 b- defN 26-Jan-08 16:19 zstd.cpython-314-x86_64-linux-gnu.so
│ │  -rw-r--r--  2.0 unx     1320 b- defN 26-Jan-08 16:19 zstd-1.5.7.3.dist-info/licenses/LICENSE
│ │  -rw-r--r--  2.0 unx    29487 b- defN 26-Jan-08 16:19 zstd-1.5.7.3.dist-info/METADATA
│ │  -rw-r--r--  2.0 unx      104 b- defN 26-Jan-08 16:19 zstd-1.5.7.3.dist-info/WHEEL
│ │  -rw-r--r--  2.0 unx        5 b- defN 26-Jan-08 16:19 zstd-1.5.7.3.dist-info/top_level.txt
│ │  -rw-rw-r--  2.0 unx      485 b- defN 26-Jan-08 16:19 zstd-1.5.7.3.dist-info/RECORD
│ │ -6 files, 107561 bytes uncompressed, 37699 bytes compressed:  65.0%
│ │ +6 files, 107561 bytes uncompressed, 37690 bytes compressed:  65.0%
│ ├── zipdetails --redact --walk --utc {}
│ │ @@ -2,244 +2,244 @@
│ │  0000 LOCAL HEADER #1       04034B50 (67324752)
│ │  0004 Extract Zip Spec      14 (20) '2.0'
│ │  0005 Extract OS            00 (0) 'MS-DOS'
│ │  0006 General Purpose Flag  0000 (0)
│ │       [Bits 1-2]            0 'Normal Compression'
│ │  0008 Compression Method    0008 (8) 'Deflated'
│ │  000A Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ -000E CRC                   E4075B42 (3825687362)
│ │ -0012 Compressed Size       00007A8E (31374)
│ │ +000E CRC                   FF5EC5FF (4284401151)
│ │ +0012 Compressed Size       00007A84 (31364)
│ │  0016 Uncompressed Size     00012980 (76160)
│ │  001A Filename Length       0024 (36)
│ │  001C Extra Length          0000 (0)
│ │  001E Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │  0042 PAYLOAD
│ │  
│ │ -7AD0 LOCAL HEADER #2       04034B50 (67324752)
│ │ -7AD4 Extract Zip Spec      14 (20) '2.0'
│ │ -7AD5 Extract OS            00 (0) 'MS-DOS'
│ │ -7AD6 General Purpose Flag  0000 (0)
│ │ -     [Bits 1-2]            0 'Normal Compression'
│ │ -7AD8 Compression Method    0008 (8) 'Deflated'
│ │ -7ADA Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ -7ADE CRC                   2D5494F8 (760517880)
│ │ -7AE2 Compressed Size       000002BF (703)
│ │ -7AE6 Uncompressed Size     00000528 (1320)
│ │ -7AEA Filename Length       0027 (39)
│ │ -7AEC Extra Length          0000 (0)
│ │ -7AEE Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ -7B15 PAYLOAD
│ │ -
│ │ -7DD4 LOCAL HEADER #3       04034B50 (67324752)
│ │ -7DD8 Extract Zip Spec      14 (20) '2.0'
│ │ -7DD9 Extract OS            00 (0) 'MS-DOS'
│ │ -7DDA General Purpose Flag  0000 (0)
│ │ -     [Bits 1-2]            0 'Normal Compression'
│ │ -7DDC Compression Method    0008 (8) 'Deflated'
│ │ -7DDE Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ -7DE2 CRC                   567825B5 (1450714549)
│ │ -7DE6 Compressed Size       0000144A (5194)
│ │ -7DEA Uncompressed Size     0000732F (29487)
│ │ -7DEE Filename Length       001F (31)
│ │ -7DF0 Extra Length          0000 (0)
│ │ -7DF2 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ -7E11 PAYLOAD
│ │ -
│ │ -925B LOCAL HEADER #4       04034B50 (67324752)
│ │ -925F Extract Zip Spec      14 (20) '2.0'
│ │ -9260 Extract OS            00 (0) 'MS-DOS'
│ │ -9261 General Purpose Flag  0000 (0)
│ │ -     [Bits 1-2]            0 'Normal Compression'
│ │ -9263 Compression Method    0008 (8) 'Deflated'
│ │ -9265 Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ -9269 CRC                   5F917162 (1603367266)
│ │ -926D Compressed Size       00000065 (101)
│ │ -9271 Uncompressed Size     00000068 (104)
│ │ -9275 Filename Length       001C (28)
│ │ -9277 Extra Length          0000 (0)
│ │ -9279 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ -9295 PAYLOAD               XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
│ │ -
│ │ -92FA LOCAL HEADER #5       04034B50 (67324752)
│ │ -92FE Extract Zip Spec      14 (20) '2.0'
│ │ -92FF Extract OS            00 (0) 'MS-DOS'
│ │ -9300 General Purpose Flag  0000 (0)
│ │ -     [Bits 1-2]            0 'Normal Compression'
│ │ -9302 Compression Method    0008 (8) 'Deflated'
│ │ -9304 Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ -9308 CRC                   BE768730 (3195438896)
│ │ -930C Compressed Size       00000007 (7)
│ │ -9310 Uncompressed Size     00000005 (5)
│ │ -9314 Filename Length       0024 (36)
│ │ -9316 Extra Length          0000 (0)
│ │ -9318 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ -933C PAYLOAD               XXXXXXX
│ │ -
│ │ -9343 LOCAL HEADER #6       04034B50 (67324752)
│ │ -9347 Extract Zip Spec      14 (20) '2.0'
│ │ -9348 Extract OS            00 (0) 'MS-DOS'
│ │ -9349 General Purpose Flag  0000 (0)
│ │ -     [Bits 1-2]            0 'Normal Compression'
│ │ -934B Compression Method    0008 (8) 'Deflated'
│ │ -934D Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ -9351 CRC                   260B5B7D (638278525)
│ │ -9355 Compressed Size       00000140 (320)
│ │ -9359 Uncompressed Size     000001E5 (485)
│ │ -935D Filename Length       001D (29)
│ │ -935F Extra Length          0000 (0)
│ │ -9361 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ -937E PAYLOAD
│ │ -
│ │ -94BE CENTRAL HEADER #1     02014B50 (33639248)
│ │ -94C2 Created Zip Spec      14 (20) '2.0'
│ │ -94C3 Created OS            03 (3) 'Unix'
│ │ -94C4 Extract Zip Spec      14 (20) '2.0'
│ │ -94C5 Extract OS            00 (0) 'MS-DOS'
│ │ -94C6 General Purpose Flag  0000 (0)
│ │ -     [Bits 1-2]            0 'Normal Compression'
│ │ -94C8 Compression Method    0008 (8) 'Deflated'
│ │ -94CA Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ -94CE CRC                   E4075B42 (3825687362)
│ │ -94D2 Compressed Size       00007A8E (31374)
│ │ -94D6 Uncompressed Size     00012980 (76160)
│ │ -94DA Filename Length       0024 (36)
│ │ -94DC Extra Length          0000 (0)
│ │ -94DE Comment Length        0000 (0)
│ │ -94E0 Disk Start            0000 (0)
│ │ -94E2 Int File Attributes   0000 (0)
│ │ +7AC6 LOCAL HEADER #2       04034B50 (67324752)
│ │ +7ACA Extract Zip Spec      14 (20) '2.0'
│ │ +7ACB Extract OS            00 (0) 'MS-DOS'
│ │ +7ACC General Purpose Flag  0000 (0)
│ │ +     [Bits 1-2]            0 'Normal Compression'
│ │ +7ACE Compression Method    0008 (8) 'Deflated'
│ │ +7AD0 Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ +7AD4 CRC                   2D5494F8 (760517880)
│ │ +7AD8 Compressed Size       000002BF (703)
│ │ +7ADC Uncompressed Size     00000528 (1320)
│ │ +7AE0 Filename Length       0027 (39)
│ │ +7AE2 Extra Length          0000 (0)
│ │ +7AE4 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ +7B0B PAYLOAD
│ │ +
│ │ +7DCA LOCAL HEADER #3       04034B50 (67324752)
│ │ +7DCE Extract Zip Spec      14 (20) '2.0'
│ │ +7DCF Extract OS            00 (0) 'MS-DOS'
│ │ +7DD0 General Purpose Flag  0000 (0)
│ │ +     [Bits 1-2]            0 'Normal Compression'
│ │ +7DD2 Compression Method    0008 (8) 'Deflated'
│ │ +7DD4 Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ +7DD8 CRC                   567825B5 (1450714549)
│ │ +7DDC Compressed Size       0000144A (5194)
│ │ +7DE0 Uncompressed Size     0000732F (29487)
│ │ +7DE4 Filename Length       001F (31)
│ │ +7DE6 Extra Length          0000 (0)
│ │ +7DE8 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ +7E07 PAYLOAD
│ │ +
│ │ +9251 LOCAL HEADER #4       04034B50 (67324752)
│ │ +9255 Extract Zip Spec      14 (20) '2.0'
│ │ +9256 Extract OS            00 (0) 'MS-DOS'
│ │ +9257 General Purpose Flag  0000 (0)
│ │ +     [Bits 1-2]            0 'Normal Compression'
│ │ +9259 Compression Method    0008 (8) 'Deflated'
│ │ +925B Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ +925F CRC                   5F917162 (1603367266)
│ │ +9263 Compressed Size       00000065 (101)
│ │ +9267 Uncompressed Size     00000068 (104)
│ │ +926B Filename Length       001C (28)
│ │ +926D Extra Length          0000 (0)
│ │ +926F Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ +928B PAYLOAD               XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
│ │ +
│ │ +92F0 LOCAL HEADER #5       04034B50 (67324752)
│ │ +92F4 Extract Zip Spec      14 (20) '2.0'
│ │ +92F5 Extract OS            00 (0) 'MS-DOS'
│ │ +92F6 General Purpose Flag  0000 (0)
│ │ +     [Bits 1-2]            0 'Normal Compression'
│ │ +92F8 Compression Method    0008 (8) 'Deflated'
│ │ +92FA Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ +92FE CRC                   BE768730 (3195438896)
│ │ +9302 Compressed Size       00000007 (7)
│ │ +9306 Uncompressed Size     00000005 (5)
│ │ +930A Filename Length       0024 (36)
│ │ +930C Extra Length          0000 (0)
│ │ +930E Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ +9332 PAYLOAD               XXXXXXX
│ │ +
│ │ +9339 LOCAL HEADER #6       04034B50 (67324752)
│ │ +933D Extract Zip Spec      14 (20) '2.0'
│ │ +933E Extract OS            00 (0) 'MS-DOS'
│ │ +933F General Purpose Flag  0000 (0)
│ │ +     [Bits 1-2]            0 'Normal Compression'
│ │ +9341 Compression Method    0008 (8) 'Deflated'
│ │ +9343 Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ +9347 CRC                   A4165190 (2752926096)
│ │ +934B Compressed Size       00000141 (321)
│ │ +934F Uncompressed Size     000001E5 (485)
│ │ +9353 Filename Length       001D (29)
│ │ +9355 Extra Length          0000 (0)
│ │ +9357 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ +9374 PAYLOAD
│ │ +
│ │ +94B5 CENTRAL HEADER #1     02014B50 (33639248)
│ │ +94B9 Created Zip Spec      14 (20) '2.0'
│ │ +94BA Created OS            03 (3) 'Unix'
│ │ +94BB Extract Zip Spec      14 (20) '2.0'
│ │ +94BC Extract OS            00 (0) 'MS-DOS'
│ │ +94BD General Purpose Flag  0000 (0)
│ │ +     [Bits 1-2]            0 'Normal Compression'
│ │ +94BF Compression Method    0008 (8) 'Deflated'
│ │ +94C1 Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ +94C5 CRC                   FF5EC5FF (4284401151)
│ │ +94C9 Compressed Size       00007A84 (31364)
│ │ +94CD Uncompressed Size     00012980 (76160)
│ │ +94D1 Filename Length       0024 (36)
│ │ +94D3 Extra Length          0000 (0)
│ │ +94D5 Comment Length        0000 (0)
│ │ +94D7 Disk Start            0000 (0)
│ │ +94D9 Int File Attributes   0000 (0)
│ │       [Bit 0]               0 'Binary Data'
│ │ -94E4 Ext File Attributes   81ED0000 (2179792896)
│ │ +94DB Ext File Attributes   81ED0000 (2179792896)
│ │       [Bits 16-24]          01ED (493) 'Unix attrib: rwxr-xr-x'
│ │       [Bits 28-31]          08 (8) 'Regular File'
│ │ -94E8 Local Header Offset   00000000 (0)
│ │ -94EC Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ +94DF Local Header Offset   00000000 (0)
│ │ +94E3 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │  
│ │ -9510 CENTRAL HEADER #2     02014B50 (33639248)
│ │ -9514 Created Zip Spec      14 (20) '2.0'
│ │ -9515 Created OS            03 (3) 'Unix'
│ │ -9516 Extract Zip Spec      14 (20) '2.0'
│ │ -9517 Extract OS            00 (0) 'MS-DOS'
│ │ -9518 General Purpose Flag  0000 (0)
│ │ -     [Bits 1-2]            0 'Normal Compression'
│ │ -951A Compression Method    0008 (8) 'Deflated'
│ │ -951C Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ -9520 CRC                   2D5494F8 (760517880)
│ │ -9524 Compressed Size       000002BF (703)
│ │ -9528 Uncompressed Size     00000528 (1320)
│ │ -952C Filename Length       0027 (39)
│ │ -952E Extra Length          0000 (0)
│ │ -9530 Comment Length        0000 (0)
│ │ -9532 Disk Start            0000 (0)
│ │ -9534 Int File Attributes   0000 (0)
│ │ +9507 CENTRAL HEADER #2     02014B50 (33639248)
│ │ +950B Created Zip Spec      14 (20) '2.0'
│ │ +950C Created OS            03 (3) 'Unix'
│ │ +950D Extract Zip Spec      14 (20) '2.0'
│ │ +950E Extract OS            00 (0) 'MS-DOS'
│ │ +950F General Purpose Flag  0000 (0)
│ │ +     [Bits 1-2]            0 'Normal Compression'
│ │ +9511 Compression Method    0008 (8) 'Deflated'
│ │ +9513 Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ +9517 CRC                   2D5494F8 (760517880)
│ │ +951B Compressed Size       000002BF (703)
│ │ +951F Uncompressed Size     00000528 (1320)
│ │ +9523 Filename Length       0027 (39)
│ │ +9525 Extra Length          0000 (0)
│ │ +9527 Comment Length        0000 (0)
│ │ +9529 Disk Start            0000 (0)
│ │ +952B Int File Attributes   0000 (0)
│ │       [Bit 0]               0 'Binary Data'
│ │ -9536 Ext File Attributes   81A40000 (2175008768)
│ │ +952D Ext File Attributes   81A40000 (2175008768)
│ │       [Bits 16-24]          01A4 (420) 'Unix attrib: rw-r--r--'
│ │       [Bits 28-31]          08 (8) 'Regular File'
│ │ -953A Local Header Offset   00007AD0 (31440)
│ │ -953E Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ +9531 Local Header Offset   00007AC6 (31430)
│ │ +9535 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │  
│ │ -9565 CENTRAL HEADER #3     02014B50 (33639248)
│ │ -9569 Created Zip Spec      14 (20) '2.0'
│ │ -956A Created OS            03 (3) 'Unix'
│ │ -956B Extract Zip Spec      14 (20) '2.0'
│ │ -956C Extract OS            00 (0) 'MS-DOS'
│ │ -956D General Purpose Flag  0000 (0)
│ │ -     [Bits 1-2]            0 'Normal Compression'
│ │ -956F Compression Method    0008 (8) 'Deflated'
│ │ -9571 Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ -9575 CRC                   567825B5 (1450714549)
│ │ -9579 Compressed Size       0000144A (5194)
│ │ -957D Uncompressed Size     0000732F (29487)
│ │ -9581 Filename Length       001F (31)
│ │ -9583 Extra Length          0000 (0)
│ │ -9585 Comment Length        0000 (0)
│ │ -9587 Disk Start            0000 (0)
│ │ -9589 Int File Attributes   0000 (0)
│ │ +955C CENTRAL HEADER #3     02014B50 (33639248)
│ │ +9560 Created Zip Spec      14 (20) '2.0'
│ │ +9561 Created OS            03 (3) 'Unix'
│ │ +9562 Extract Zip Spec      14 (20) '2.0'
│ │ +9563 Extract OS            00 (0) 'MS-DOS'
│ │ +9564 General Purpose Flag  0000 (0)
│ │ +     [Bits 1-2]            0 'Normal Compression'
│ │ +9566 Compression Method    0008 (8) 'Deflated'
│ │ +9568 Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ +956C CRC                   567825B5 (1450714549)
│ │ +9570 Compressed Size       0000144A (5194)
│ │ +9574 Uncompressed Size     0000732F (29487)
│ │ +9578 Filename Length       001F (31)
│ │ +957A Extra Length          0000 (0)
│ │ +957C Comment Length        0000 (0)
│ │ +957E Disk Start            0000 (0)
│ │ +9580 Int File Attributes   0000 (0)
│ │       [Bit 0]               0 'Binary Data'
│ │ -958B Ext File Attributes   81A40000 (2175008768)
│ │ +9582 Ext File Attributes   81A40000 (2175008768)
│ │       [Bits 16-24]          01A4 (420) 'Unix attrib: rw-r--r--'
│ │       [Bits 28-31]          08 (8) 'Regular File'
│ │ -958F Local Header Offset   00007DD4 (32212)
│ │ -9593 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ +9586 Local Header Offset   00007DCA (32202)
│ │ +958A Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │  
│ │ -95B2 CENTRAL HEADER #4     02014B50 (33639248)
│ │ -95B6 Created Zip Spec      14 (20) '2.0'
│ │ -95B7 Created OS            03 (3) 'Unix'
│ │ -95B8 Extract Zip Spec      14 (20) '2.0'
│ │ -95B9 Extract OS            00 (0) 'MS-DOS'
│ │ -95BA General Purpose Flag  0000 (0)
│ │ -     [Bits 1-2]            0 'Normal Compression'
│ │ -95BC Compression Method    0008 (8) 'Deflated'
│ │ -95BE Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ -95C2 CRC                   5F917162 (1603367266)
│ │ -95C6 Compressed Size       00000065 (101)
│ │ -95CA Uncompressed Size     00000068 (104)
│ │ -95CE Filename Length       001C (28)
│ │ -95D0 Extra Length          0000 (0)
│ │ -95D2 Comment Length        0000 (0)
│ │ -95D4 Disk Start            0000 (0)
│ │ -95D6 Int File Attributes   0000 (0)
│ │ +95A9 CENTRAL HEADER #4     02014B50 (33639248)
│ │ +95AD Created Zip Spec      14 (20) '2.0'
│ │ +95AE Created OS            03 (3) 'Unix'
│ │ +95AF Extract Zip Spec      14 (20) '2.0'
│ │ +95B0 Extract OS            00 (0) 'MS-DOS'
│ │ +95B1 General Purpose Flag  0000 (0)
│ │ +     [Bits 1-2]            0 'Normal Compression'
│ │ +95B3 Compression Method    0008 (8) 'Deflated'
│ │ +95B5 Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ +95B9 CRC                   5F917162 (1603367266)
│ │ +95BD Compressed Size       00000065 (101)
│ │ +95C1 Uncompressed Size     00000068 (104)
│ │ +95C5 Filename Length       001C (28)
│ │ +95C7 Extra Length          0000 (0)
│ │ +95C9 Comment Length        0000 (0)
│ │ +95CB Disk Start            0000 (0)
│ │ +95CD Int File Attributes   0000 (0)
│ │       [Bit 0]               0 'Binary Data'
│ │ -95D8 Ext File Attributes   81A40000 (2175008768)
│ │ +95CF Ext File Attributes   81A40000 (2175008768)
│ │       [Bits 16-24]          01A4 (420) 'Unix attrib: rw-r--r--'
│ │       [Bits 28-31]          08 (8) 'Regular File'
│ │ -95DC Local Header Offset   0000925B (37467)
│ │ -95E0 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ +95D3 Local Header Offset   00009251 (37457)
│ │ +95D7 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │  
│ │ -95FC CENTRAL HEADER #5     02014B50 (33639248)
│ │ -9600 Created Zip Spec      14 (20) '2.0'
│ │ -9601 Created OS            03 (3) 'Unix'
│ │ -9602 Extract Zip Spec      14 (20) '2.0'
│ │ -9603 Extract OS            00 (0) 'MS-DOS'
│ │ -9604 General Purpose Flag  0000 (0)
│ │ -     [Bits 1-2]            0 'Normal Compression'
│ │ -9606 Compression Method    0008 (8) 'Deflated'
│ │ -9608 Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ -960C CRC                   BE768730 (3195438896)
│ │ -9610 Compressed Size       00000007 (7)
│ │ -9614 Uncompressed Size     00000005 (5)
│ │ -9618 Filename Length       0024 (36)
│ │ -961A Extra Length          0000 (0)
│ │ -961C Comment Length        0000 (0)
│ │ -961E Disk Start            0000 (0)
│ │ -9620 Int File Attributes   0000 (0)
│ │ +95F3 CENTRAL HEADER #5     02014B50 (33639248)
│ │ +95F7 Created Zip Spec      14 (20) '2.0'
│ │ +95F8 Created OS            03 (3) 'Unix'
│ │ +95F9 Extract Zip Spec      14 (20) '2.0'
│ │ +95FA Extract OS            00 (0) 'MS-DOS'
│ │ +95FB General Purpose Flag  0000 (0)
│ │ +     [Bits 1-2]            0 'Normal Compression'
│ │ +95FD Compression Method    0008 (8) 'Deflated'
│ │ +95FF Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ +9603 CRC                   BE768730 (3195438896)
│ │ +9607 Compressed Size       00000007 (7)
│ │ +960B Uncompressed Size     00000005 (5)
│ │ +960F Filename Length       0024 (36)
│ │ +9611 Extra Length          0000 (0)
│ │ +9613 Comment Length        0000 (0)
│ │ +9615 Disk Start            0000 (0)
│ │ +9617 Int File Attributes   0000 (0)
│ │       [Bit 0]               0 'Binary Data'
│ │ -9622 Ext File Attributes   81A40000 (2175008768)
│ │ +9619 Ext File Attributes   81A40000 (2175008768)
│ │       [Bits 16-24]          01A4 (420) 'Unix attrib: rw-r--r--'
│ │       [Bits 28-31]          08 (8) 'Regular File'
│ │ -9626 Local Header Offset   000092FA (37626)
│ │ -962A Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ +961D Local Header Offset   000092F0 (37616)
│ │ +9621 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │  
│ │ -964E CENTRAL HEADER #6     02014B50 (33639248)
│ │ -9652 Created Zip Spec      14 (20) '2.0'
│ │ -9653 Created OS            03 (3) 'Unix'
│ │ -9654 Extract Zip Spec      14 (20) '2.0'
│ │ -9655 Extract OS            00 (0) 'MS-DOS'
│ │ -9656 General Purpose Flag  0000 (0)
│ │ -     [Bits 1-2]            0 'Normal Compression'
│ │ -9658 Compression Method    0008 (8) 'Deflated'
│ │ -965A Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ -965E CRC                   260B5B7D (638278525)
│ │ -9662 Compressed Size       00000140 (320)
│ │ -9666 Uncompressed Size     000001E5 (485)
│ │ -966A Filename Length       001D (29)
│ │ -966C Extra Length          0000 (0)
│ │ -966E Comment Length        0000 (0)
│ │ -9670 Disk Start            0000 (0)
│ │ -9672 Int File Attributes   0000 (0)
│ │ +9645 CENTRAL HEADER #6     02014B50 (33639248)
│ │ +9649 Created Zip Spec      14 (20) '2.0'
│ │ +964A Created OS            03 (3) 'Unix'
│ │ +964B Extract Zip Spec      14 (20) '2.0'
│ │ +964C Extract OS            00 (0) 'MS-DOS'
│ │ +964D General Purpose Flag  0000 (0)
│ │ +     [Bits 1-2]            0 'Normal Compression'
│ │ +964F Compression Method    0008 (8) 'Deflated'
│ │ +9651 Modification Time     5C288279 (1546158713) 'Thu Jan  8 16:19:50 2026'
│ │ +9655 CRC                   A4165190 (2752926096)
│ │ +9659 Compressed Size       00000141 (321)
│ │ +965D Uncompressed Size     000001E5 (485)
│ │ +9661 Filename Length       001D (29)
│ │ +9663 Extra Length          0000 (0)
│ │ +9665 Comment Length        0000 (0)
│ │ +9667 Disk Start            0000 (0)
│ │ +9669 Int File Attributes   0000 (0)
│ │       [Bit 0]               0 'Binary Data'
│ │ -9674 Ext File Attributes   81B40000 (2176057344)
│ │ +966B Ext File Attributes   81B40000 (2176057344)
│ │       [Bits 16-24]          01B4 (436) 'Unix attrib: rw-rw-r--'
│ │       [Bits 28-31]          08 (8) 'Regular File'
│ │ -9678 Local Header Offset   00009343 (37699)
│ │ -967C Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │ +966F Local Header Offset   00009339 (37689)
│ │ +9673 Filename              'XXXXXXXXXXXXXXXXXXXXXXXXXXXXX'
│ │  
│ │ -9699 END CENTRAL HEADER    06054B50 (101010256)
│ │ -969D Number of this disk   0000 (0)
│ │ -969F Central Dir Disk no   0000 (0)
│ │ -96A1 Entries in this disk  0006 (6)
│ │ -96A3 Total Entries         0006 (6)
│ │ -96A5 Size of Central Dir   000001DB (475)
│ │ -96A9 Offset to Central Dir 000094BE (38078)
│ │ -96AD Comment Length        0000 (0)
│ │ +9690 END CENTRAL HEADER    06054B50 (101010256)
│ │ +9694 Number of this disk   0000 (0)
│ │ +9696 Central Dir Disk no   0000 (0)
│ │ +9698 Entries in this disk  0006 (6)
│ │ +969A Total Entries         0006 (6)
│ │ +969C Size of Central Dir   000001DB (475)
│ │ +96A0 Offset to Central Dir 000094B5 (38069)
│ │ +96A4 Comment Length        0000 (0)
│ │  #
│ │  # Done
│ ├── zstd.cpython-314-x86_64-linux-gnu.so
│ │ ├── readelf --wide --dynamic {}
│ │ │ @@ -1,13 +1,13 @@
│ │ │  
│ │ │  Dynamic section at offset 0x5c28 contains 29 entries:
│ │ │    Tag        Type                         Name/Value
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libzstd.so.1]
│ │ │   0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
│ │ │ - 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/8iy0w3bplr1lf7f35k7lrllmf9bh458j-python3.14-zstd-1.5.7.3/lib:/nix/store/k9j95q6b9888dhfj4ymxxjh2m3ibdsyp-zstd-1.5.7/lib:/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib:/nix/store/4xqn7w1bzyqq6sbdwsa2kq6718vj9f6g-gcc-16.2.0-lib/lib]
│ │ │ + 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/v7jy3irl8ginrlal9i63pcnrl5cby5xq-python3.14-zstd-1.5.7.3/lib:/nix/store/k9j95q6b9888dhfj4ymxxjh2m3ibdsyp-zstd-1.5.7/lib:/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib:/nix/store/4xqn7w1bzyqq6sbdwsa2kq6718vj9f6g-gcc-16.2.0-lib/lib]
│ │ │   0x000000000000000c (INIT)               0x2000
│ │ │   0x000000000000000d (FINI)               0x37f0
│ │ │   0x0000000000000019 (INIT_ARRAY)         0x6c18
│ │ │   0x000000000000001b (INIT_ARRAYSZ)       8 (bytes)
│ │ │   0x000000000000001a (FINI_ARRAY)         0x6c20
│ │ │   0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
│ │ │   0x0000000000000004 (HASH)               0x270
│ │ ├── readelf --wide --debug-dump=info {}
│ │ │ @@ -3,41 +3,41 @@
│ │ │    Compilation Unit @ offset 0:
│ │ │     Length:        0x33c (32-bit)
│ │ │     Version:       5
│ │ │     Unit Type:     DW_UT_compile (1)
│ │ │     Abbrev Offset: 0
│ │ │     Pointer Size:  8
│ │ │   <0><c>: Abbrev Number: 9 (DW_TAG_compile_unit)
│ │ │ -    <d>   DW_AT_producer    : (strp) (offset: 0x1d): GNU C99 16.2.0 -U _FORTIFY_SOURCE -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=3 -mno-omit-leaf-frame-pointer -mtls-dialect=gnu2 -mtune=generic -march=x86-64 -g -O2 -O3 -O3 -std=c99 -fstack-clash-protection -fzero-call-used-regs=used-gpr -fstrict-flex-arrays=1 -fstack-protector-strong -fno-omit-frame-pointer -fno-strict-overflow -fPIC -fno-lto -fvisibility=default -frandom-seed=8iy0w3bplr --param=ssp-buffer-size=4
│ │ │ +    <d>   DW_AT_producer    : (strp) (offset: 0x46): GNU C99 16.2.0 -U _FORTIFY_SOURCE -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=3 -mno-omit-leaf-frame-pointer -mtls-dialect=gnu2 -mtune=generic -march=x86-64 -g -O2 -O3 -O3 -std=c99 -fstack-clash-protection -fzero-call-used-regs=used-gpr -fstrict-flex-arrays=1 -fstack-protector-strong -fno-omit-frame-pointer -fno-strict-overflow -fPIC -fno-lto -fvisibility=default -frandom-seed=v7jy3irl8g --param=ssp-buffer-size=4
│ │ │      <11>   DW_AT_language    : (data1) 12	(ANSI C99)
│ │ │      <12>   DW_AT_name        : (line_strp) (offset: 0x14): src/debug.c
│ │ │      <16>   DW_AT_comp_dir    : (line_strp) (offset: 0): /build/zstd-1.5.7.3
│ │ │      <1a>   DW_AT_low_pc      : (addr) 0x2420
│ │ │      <22>   DW_AT_high_pc     : (data8) 0x83
│ │ │      <2a>   DW_AT_stmt_list   : (sec_offset) 0
│ │ │   <1><2e>: Abbrev Number: 3 (DW_TAG_base_type)
│ │ │      <2f>   DW_AT_byte_size   : (data1) 8
│ │ │      <30>   DW_AT_encoding    : (data1) 7	(unsigned)
│ │ │ -    <31>   DW_AT_name        : (strp) (offset: 0x7a6): long unsigned int
│ │ │ +    <31>   DW_AT_name        : (strp) (offset: 0x7ba): long unsigned int
│ │ │   <1><35>: Abbrev Number: 3 (DW_TAG_base_type)
│ │ │      <36>   DW_AT_byte_size   : (data1) 4
│ │ │      <37>   DW_AT_encoding    : (data1) 7	(unsigned)
│ │ │ -    <38>   DW_AT_name        : (strp) (offset: 0x7ab): unsigned int
│ │ │ +    <38>   DW_AT_name        : (strp) (offset: 0x7bf): unsigned int
│ │ │   <1><3c>: Abbrev Number: 3 (DW_TAG_base_type)
│ │ │      <3d>   DW_AT_byte_size   : (data1) 1
│ │ │      <3e>   DW_AT_encoding    : (data1) 8	(unsigned char)
│ │ │ -    <3f>   DW_AT_name        : (strp) (offset: 0x1c1): unsigned char
│ │ │ +    <3f>   DW_AT_name        : (strp) (offset: 0x26): unsigned char
│ │ │   <1><43>: Abbrev Number: 3 (DW_TAG_base_type)
│ │ │      <44>   DW_AT_byte_size   : (data1) 2
│ │ │      <45>   DW_AT_encoding    : (data1) 7	(unsigned)
│ │ │      <46>   DW_AT_name        : (strp) (offset: 0x1f1): short unsigned int
│ │ │   <1><4a>: Abbrev Number: 3 (DW_TAG_base_type)
│ │ │      <4b>   DW_AT_byte_size   : (data1) 1
│ │ │      <4c>   DW_AT_encoding    : (data1) 6	(signed char)
│ │ │ -    <4d>   DW_AT_name        : (strp) (offset: 0x1c3): signed char
│ │ │ +    <4d>   DW_AT_name        : (strp) (offset: 0x28): signed char
│ │ │   <1><51>: Abbrev Number: 3 (DW_TAG_base_type)
│ │ │      <52>   DW_AT_byte_size   : (data1) 2
│ │ │      <53>   DW_AT_encoding    : (data1) 5	(signed)
│ │ │      <54>   DW_AT_name        : (strp) (offset: 0x204): short int
│ │ │   <1><58>: Abbrev Number: 10 (DW_TAG_base_type)
│ │ │      <59>   DW_AT_byte_size   : (data1) 4
│ │ │      <5a>   DW_AT_encoding    : (data1) 5	(signed)
│ │ │ @@ -45,20 +45,20 @@
│ │ │   <1><5f>: Abbrev Number: 3 (DW_TAG_base_type)
│ │ │      <60>   DW_AT_byte_size   : (data1) 8
│ │ │      <61>   DW_AT_encoding    : (data1) 5	(signed)
│ │ │      <62>   DW_AT_name        : (strp) (offset: 0xe70): long int
│ │ │   <1><66>: Abbrev Number: 3 (DW_TAG_base_type)
│ │ │      <67>   DW_AT_byte_size   : (data1) 1
│ │ │      <68>   DW_AT_encoding    : (data1) 6	(signed char)
│ │ │ -    <69>   DW_AT_name        : (strp) (offset: 0x1ca): char
│ │ │ +    <69>   DW_AT_name        : (strp) (offset: 0x2f): char
│ │ │   <1><6d>: Abbrev Number: 11 (DW_TAG_const_type)
│ │ │      <6e>   DW_AT_type        : (ref4) <0x66>, char
│ │ │   <1><72>: Abbrev Number: 4 (DW_TAG_subprogram)
│ │ │      <73>   DW_AT_external    : (flag_present) 1
│ │ │ -    <73>   DW_AT_name        : (strp) (offset: 0x1b8): printd2e
│ │ │ +    <73>   DW_AT_name        : (strp) (offset: 0x1d): printd2e
│ │ │      <77>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <77>   DW_AT_decl_line   : (data1) 83
│ │ │      <78>   DW_AT_decl_column : (implicit_const) 5
│ │ │      <78>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <78>   DW_AT_type        : (ref4) <0x58>, int
│ │ │      <7c>   DW_AT_sibling     : (ref4) <0xb7>
│ │ │   <2><80>: Abbrev Number: 1 (DW_TAG_formal_parameter)
│ │ │ @@ -100,15 +100,15 @@
│ │ │      <c2>   DW_AT_sibling     : (ref4) <0xcd>
│ │ │   <2><c6>: Abbrev Number: 14 (DW_TAG_subrange_type)
│ │ │      <c7>   DW_AT_type        : (ref4) <0x2e>, long unsigned int
│ │ │      <cb>   DW_AT_upper_bound : (data1) 63
│ │ │   <2><cc>: Abbrev Number: 0
│ │ │   <1><cd>: Abbrev Number: 4 (DW_TAG_subprogram)
│ │ │      <ce>   DW_AT_external    : (flag_present) 1
│ │ │ -    <ce>   DW_AT_name        : (strp) (offset: 0x1cf): printd2i
│ │ │ +    <ce>   DW_AT_name        : (strp) (offset: 0x34): printd2i
│ │ │      <d2>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <d2>   DW_AT_decl_line   : (data1) 74
│ │ │      <d3>   DW_AT_decl_column : (implicit_const) 5
│ │ │      <d3>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <d3>   DW_AT_type        : (ref4) <0x58>, int
│ │ │      <d7>   DW_AT_sibling     : (ref4) <0x112>
│ │ │   <2><db>: Abbrev Number: 1 (DW_TAG_formal_parameter)
│ │ │ @@ -140,15 +140,15 @@
│ │ │      <10b>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <10b>   DW_AT_decl_line   : (data1) 78
│ │ │      <10c>   DW_AT_decl_column : (data1) 7
│ │ │      <10d>   DW_AT_type        : (ref4) <0xbd>, char
│ │ │   <2><111>: Abbrev Number: 0
│ │ │   <1><112>: Abbrev Number: 4 (DW_TAG_subprogram)
│ │ │      <113>   DW_AT_external    : (flag_present) 1
│ │ │ -    <113>   DW_AT_name        : (strp) (offset: 0x1d8): printd2n
│ │ │ +    <113>   DW_AT_name        : (strp) (offset: 0x3d): printd2n
│ │ │      <117>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <117>   DW_AT_decl_line   : (data1) 64
│ │ │      <118>   DW_AT_decl_column : (implicit_const) 5
│ │ │      <118>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <118>   DW_AT_type        : (ref4) <0x58>, int
│ │ │      <11c>   DW_AT_sibling     : (ref4) <0x157>
│ │ │   <2><120>: Abbrev Number: 1 (DW_TAG_formal_parameter)
│ │ │ @@ -442,15 +442,15 @@
│ │ │    Compilation Unit @ offset 0x340:
│ │ │     Length:        0x3ad4 (32-bit)
│ │ │     Version:       5
│ │ │     Unit Type:     DW_UT_compile (1)
│ │ │     Abbrev Offset: 0xfd
│ │ │     Pointer Size:  8
│ │ │   <0><34c>: Abbrev Number: 68 (DW_TAG_compile_unit)
│ │ │ -    <34d>   DW_AT_producer    : (strp) (offset: 0x1d): GNU C99 16.2.0 -U _FORTIFY_SOURCE -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=3 -mno-omit-leaf-frame-pointer -mtls-dialect=gnu2 -mtune=generic -march=x86-64 -g -O2 -O3 -O3 -std=c99 -fstack-clash-protection -fzero-call-used-regs=used-gpr -fstrict-flex-arrays=1 -fstack-protector-strong -fno-omit-frame-pointer -fno-strict-overflow -fPIC -fno-lto -fvisibility=default -frandom-seed=8iy0w3bplr --param=ssp-buffer-size=4
│ │ │ +    <34d>   DW_AT_producer    : (strp) (offset: 0x46): GNU C99 16.2.0 -U _FORTIFY_SOURCE -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=3 -mno-omit-leaf-frame-pointer -mtls-dialect=gnu2 -mtune=generic -march=x86-64 -g -O2 -O3 -O3 -std=c99 -fstack-clash-protection -fzero-call-used-regs=used-gpr -fstrict-flex-arrays=1 -fstack-protector-strong -fno-omit-frame-pointer -fno-strict-overflow -fPIC -fno-lto -fvisibility=default -frandom-seed=v7jy3irl8g --param=ssp-buffer-size=4
│ │ │      <351>   DW_AT_language    : (data1) 12	(ANSI C99)
│ │ │      <352>   DW_AT_name        : (line_strp) (offset: 0x24): src/python-zstd.c
│ │ │      <356>   DW_AT_comp_dir    : (line_strp) (offset: 0): /build/zstd-1.5.7.3
│ │ │      <35a>   DW_AT_low_pc      : (addr) 0x24b0
│ │ │      <362>   DW_AT_high_pc     : (data8) 0xfdc
│ │ │      <36a>   DW_AT_stmt_list   : (sec_offset) 0x92
│ │ │   <1><36e>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ @@ -458,15 +458,15 @@
│ │ │      <373>   DW_AT_decl_file   : (data1) 5
│ │ │      <374>   DW_AT_decl_line   : (data1) 229
│ │ │      <375>   DW_AT_decl_column : (data1) 23
│ │ │      <376>   DW_AT_type        : (ref4) <0x37a>, long unsigned int
│ │ │   <1><37a>: Abbrev Number: 18 (DW_TAG_base_type)
│ │ │      <37b>   DW_AT_byte_size   : (data1) 8
│ │ │      <37c>   DW_AT_encoding    : (data1) 7	(unsigned)
│ │ │ -    <37d>   DW_AT_name        : (strp) (offset: 0x7a6): long unsigned int
│ │ │ +    <37d>   DW_AT_name        : (strp) (offset: 0x7ba): long unsigned int
│ │ │   <1><381>: Abbrev Number: 69 (DW_TAG_base_type)
│ │ │      <382>   DW_AT_byte_size   : (data1) 4
│ │ │      <383>   DW_AT_encoding    : (data1) 5	(signed)
│ │ │      <384>   DW_AT_name        : (string) int
│ │ │   <1><388>: Abbrev Number: 18 (DW_TAG_base_type)
│ │ │      <389>   DW_AT_byte_size   : (data1) 8
│ │ │      <38a>   DW_AT_encoding    : (data1) 5	(signed)
│ │ │ @@ -478,41 +478,41 @@
│ │ │   <1><396>: Abbrev Number: 5 (DW_TAG_pointer_type)
│ │ │      <397>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <397>   DW_AT_type        : (ref4) <0x39b>
│ │ │   <1><39b>: Abbrev Number: 70 (DW_TAG_const_type)
│ │ │   <1><39c>: Abbrev Number: 18 (DW_TAG_base_type)
│ │ │      <39d>   DW_AT_byte_size   : (data1) 4
│ │ │      <39e>   DW_AT_encoding    : (data1) 7	(unsigned)
│ │ │ -    <39f>   DW_AT_name        : (strp) (offset: 0x7ab): unsigned int
│ │ │ +    <39f>   DW_AT_name        : (strp) (offset: 0x7bf): unsigned int
│ │ │   <1><3a3>: Abbrev Number: 71 (DW_TAG_pointer_type)
│ │ │      <3a4>   DW_AT_byte_size   : (data1) 8
│ │ │   <1><3a5>: Abbrev Number: 18 (DW_TAG_base_type)
│ │ │      <3a6>   DW_AT_byte_size   : (data1) 1
│ │ │      <3a7>   DW_AT_encoding    : (data1) 8	(unsigned char)
│ │ │ -    <3a8>   DW_AT_name        : (strp) (offset: 0x1c1): unsigned char
│ │ │ +    <3a8>   DW_AT_name        : (strp) (offset: 0x26): unsigned char
│ │ │   <1><3ac>: Abbrev Number: 18 (DW_TAG_base_type)
│ │ │      <3ad>   DW_AT_byte_size   : (data1) 2
│ │ │      <3ae>   DW_AT_encoding    : (data1) 7	(unsigned)
│ │ │      <3af>   DW_AT_name        : (strp) (offset: 0x1f1): short unsigned int
│ │ │   <1><3b3>: Abbrev Number: 18 (DW_TAG_base_type)
│ │ │      <3b4>   DW_AT_byte_size   : (data1) 1
│ │ │      <3b5>   DW_AT_encoding    : (data1) 6	(signed char)
│ │ │ -    <3b6>   DW_AT_name        : (strp) (offset: 0x1c3): signed char
│ │ │ +    <3b6>   DW_AT_name        : (strp) (offset: 0x28): signed char
│ │ │   <1><3ba>: Abbrev Number: 18 (DW_TAG_base_type)
│ │ │      <3bb>   DW_AT_byte_size   : (data1) 2
│ │ │      <3bc>   DW_AT_encoding    : (data1) 5	(signed)
│ │ │      <3bd>   DW_AT_name        : (strp) (offset: 0x204): short int
│ │ │   <1><3c1>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ -    <3c2>   DW_AT_name        : (strp) (offset: 0x8b9): __uint16_t
│ │ │ +    <3c2>   DW_AT_name        : (strp) (offset: 0x8cd): __uint16_t
│ │ │      <3c6>   DW_AT_decl_file   : (data1) 6
│ │ │      <3c7>   DW_AT_decl_line   : (data1) 40
│ │ │      <3c8>   DW_AT_decl_column : (data1) 28
│ │ │      <3c9>   DW_AT_type        : (ref4) <0x3ac>, short unsigned int
│ │ │   <1><3cd>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ -    <3ce>   DW_AT_name        : (strp) (offset: 0xc9d): __int32_t
│ │ │ +    <3ce>   DW_AT_name        : (strp) (offset: 0xcb1): __int32_t
│ │ │      <3d2>   DW_AT_decl_file   : (data1) 6
│ │ │      <3d3>   DW_AT_decl_line   : (data1) 41
│ │ │      <3d4>   DW_AT_decl_column : (data1) 20
│ │ │      <3d5>   DW_AT_type        : (ref4) <0x381>, int
│ │ │   <1><3d9>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │      <3da>   DW_AT_name        : (strp) (offset: 0x119a): __uint32_t
│ │ │      <3de>   DW_AT_decl_file   : (data1) 6
│ │ │ @@ -522,15 +522,15 @@
│ │ │   <1><3e5>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │      <3e6>   DW_AT_name        : (strp) (offset: 0x110f): __int64_t
│ │ │      <3ea>   DW_AT_decl_file   : (data1) 6
│ │ │      <3eb>   DW_AT_decl_line   : (data1) 44
│ │ │      <3ec>   DW_AT_decl_column : (data1) 25
│ │ │      <3ed>   DW_AT_type        : (ref4) <0x388>, long int
│ │ │   <1><3f1>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ -    <3f2>   DW_AT_name        : (strp) (offset: 0xb64): __uint64_t
│ │ │ +    <3f2>   DW_AT_name        : (strp) (offset: 0xb78): __uint64_t
│ │ │      <3f6>   DW_AT_decl_file   : (data1) 6
│ │ │      <3f7>   DW_AT_decl_line   : (data1) 45
│ │ │      <3f8>   DW_AT_decl_column : (data1) 27
│ │ │      <3f9>   DW_AT_type        : (ref4) <0x37a>, long unsigned int
│ │ │   <1><3fd>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │      <3fe>   DW_AT_name        : (strp) (offset: 0x167b): __time_t
│ │ │      <402>   DW_AT_decl_file   : (data1) 6
│ │ │ @@ -545,50 +545,50 @@
│ │ │      <411>   DW_AT_type        : (ref4) <0x388>, long int
│ │ │   <1><415>: Abbrev Number: 5 (DW_TAG_pointer_type)
│ │ │      <416>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <416>   DW_AT_type        : (ref4) <0x41a>, char
│ │ │   <1><41a>: Abbrev Number: 18 (DW_TAG_base_type)
│ │ │      <41b>   DW_AT_byte_size   : (data1) 1
│ │ │      <41c>   DW_AT_encoding    : (data1) 6	(signed char)
│ │ │ -    <41d>   DW_AT_name        : (strp) (offset: 0x1ca): char
│ │ │ +    <41d>   DW_AT_name        : (strp) (offset: 0x2f): char
│ │ │   <1><421>: Abbrev Number: 53 (DW_TAG_const_type)
│ │ │      <422>   DW_AT_type        : (ref4) <0x41a>, char
│ │ │   <1><426>: Abbrev Number: 35 (DW_TAG_array_type)
│ │ │      <427>   DW_AT_type        : (ref4) <0x41a>, char
│ │ │      <42b>   DW_AT_sibling     : (ref4) <0x436>
│ │ │   <2><42f>: Abbrev Number: 38 (DW_TAG_subrange_type)
│ │ │      <430>   DW_AT_type        : (ref4) <0x37a>, long unsigned int
│ │ │      <434>   DW_AT_upper_bound : (data1) 0
│ │ │   <2><435>: Abbrev Number: 0
│ │ │   <1><436>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ -    <437>   DW_AT_name        : (strp) (offset: 0xc9f): int32_t
│ │ │ +    <437>   DW_AT_name        : (strp) (offset: 0xcb3): int32_t
│ │ │      <43b>   DW_AT_decl_file   : (data1) 7
│ │ │      <43c>   DW_AT_decl_line   : (data1) 26
│ │ │      <43d>   DW_AT_decl_column : (data1) 19
│ │ │      <43e>   DW_AT_type        : (ref4) <0x3cd>, __int32_t, int
│ │ │   <1><442>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │      <443>   DW_AT_name        : (strp) (offset: 0x1111): int64_t
│ │ │      <447>   DW_AT_decl_file   : (data1) 7
│ │ │      <448>   DW_AT_decl_line   : (data1) 27
│ │ │      <449>   DW_AT_decl_column : (data1) 19
│ │ │      <44a>   DW_AT_type        : (ref4) <0x3e5>, __int64_t, long int
│ │ │   <1><44e>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ -    <44f>   DW_AT_name        : (strp) (offset: 0x8bb): uint16_t
│ │ │ +    <44f>   DW_AT_name        : (strp) (offset: 0x8cf): uint16_t
│ │ │      <453>   DW_AT_decl_file   : (data1) 8
│ │ │      <454>   DW_AT_decl_line   : (data1) 25
│ │ │      <455>   DW_AT_decl_column : (data1) 20
│ │ │      <456>   DW_AT_type        : (ref4) <0x3c1>, __uint16_t, short unsigned int
│ │ │   <1><45a>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │      <45b>   DW_AT_name        : (strp) (offset: 0x119c): uint32_t
│ │ │      <45f>   DW_AT_decl_file   : (data1) 8
│ │ │      <460>   DW_AT_decl_line   : (data1) 26
│ │ │      <461>   DW_AT_decl_column : (data1) 20
│ │ │      <462>   DW_AT_type        : (ref4) <0x3d9>, __uint32_t, unsigned int
│ │ │   <1><466>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ -    <467>   DW_AT_name        : (strp) (offset: 0xb66): uint64_t
│ │ │ +    <467>   DW_AT_name        : (strp) (offset: 0xb7a): uint64_t
│ │ │      <46b>   DW_AT_decl_file   : (data1) 8
│ │ │      <46c>   DW_AT_decl_line   : (data1) 27
│ │ │      <46d>   DW_AT_decl_column : (data1) 20
│ │ │      <46e>   DW_AT_type        : (ref4) <0x3f1>, __uint64_t, long unsigned int
│ │ │   <1><472>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │      <473>   DW_AT_name        : (strp) (offset: 0x1489): uintptr_t
│ │ │      <477>   DW_AT_decl_file   : (data1) 9
│ │ │ @@ -610,15 +610,15 @@
│ │ │   <1><493>: Abbrev Number: 18 (DW_TAG_base_type)
│ │ │      <494>   DW_AT_byte_size   : (data1) 4
│ │ │      <495>   DW_AT_encoding    : (data1) 4	(float)
│ │ │      <496>   DW_AT_name        : (strp) (offset: 0x396): _Float32
│ │ │   <1><49a>: Abbrev Number: 18 (DW_TAG_base_type)
│ │ │      <49b>   DW_AT_byte_size   : (data1) 8
│ │ │      <49c>   DW_AT_encoding    : (data1) 4	(float)
│ │ │ -    <49d>   DW_AT_name        : (strp) (offset: 0x89f): _Float64
│ │ │ +    <49d>   DW_AT_name        : (strp) (offset: 0x8b3): _Float64
│ │ │   <1><4a1>: Abbrev Number: 18 (DW_TAG_base_type)
│ │ │      <4a2>   DW_AT_byte_size   : (data1) 16
│ │ │      <4a3>   DW_AT_encoding    : (data1) 4	(float)
│ │ │      <4a4>   DW_AT_name        : (strp) (offset: 0x3ec): _Float128
│ │ │   <1><4a8>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │      <4a9>   DW_AT_name        : (strp) (offset: 0x13d7): ssize_t
│ │ │      <4ad>   DW_AT_decl_file   : (data1) 10
│ │ │ @@ -628,15 +628,15 @@
│ │ │   <1><4b4>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │      <4b5>   DW_AT_name        : (strp) (offset: 0x167d): time_t
│ │ │      <4b9>   DW_AT_decl_file   : (data1) 11
│ │ │      <4ba>   DW_AT_decl_line   : (data1) 10
│ │ │      <4bb>   DW_AT_decl_column : (data1) 18
│ │ │      <4bc>   DW_AT_type        : (ref4) <0x3fd>, __time_t, long int
│ │ │   <1><4c0>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ -    <4c1>   DW_AT_name        : (strp) (offset: 0xc07): Py_ssize_t
│ │ │ +    <4c1>   DW_AT_name        : (strp) (offset: 0xc1b): Py_ssize_t
│ │ │      <4c5>   DW_AT_decl_file   : (data1) 12
│ │ │      <4c6>   DW_AT_decl_line   : (data1) 156
│ │ │      <4c7>   DW_AT_decl_column : (data1) 25
│ │ │      <4c8>   DW_AT_type        : (ref4) <0x4a8>, ssize_t, __ssize_t, long int
│ │ │   <1><4cc>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │      <4cd>   DW_AT_name        : (strp) (offset: 0x2e4): Py_hash_t
│ │ │      <4d1>   DW_AT_decl_file   : (data1) 12
│ │ │ @@ -660,15 +660,15 @@
│ │ │      <4f2>   DW_AT_name        : (strp) (offset: 0x376): m_base
│ │ │      <4f6>   DW_AT_decl_file   : (data1) 14
│ │ │      <4f7>   DW_AT_decl_line   : (data1) 108
│ │ │      <4f8>   DW_AT_decl_column : (data1) 20
│ │ │      <4f9>   DW_AT_type        : (ref4) <0x1561>, PyModuleDef_Base, PyModuleDef_Base
│ │ │      <4fd>   DW_AT_data_member_location: (data1) 0
│ │ │   <2><4fe>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <4ff>   DW_AT_name        : (strp) (offset: 0x70e): m_name
│ │ │ +    <4ff>   DW_AT_name        : (strp) (offset: 0x722): m_name
│ │ │      <503>   DW_AT_decl_file   : (data1) 14
│ │ │      <504>   DW_AT_decl_line   : (data1) 109
│ │ │      <505>   DW_AT_decl_column : (data1) 15
│ │ │      <506>   DW_AT_type        : (ref4) <0x10f6>
│ │ │      <50a>   DW_AT_data_member_location: (data1) 40
│ │ │   <2><50b>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <50c>   DW_AT_name        : (strp) (offset: 0xf9b): m_doc
│ │ │ @@ -695,29 +695,29 @@
│ │ │      <533>   DW_AT_name        : (strp) (offset: 0x1330): m_slots
│ │ │      <537>   DW_AT_decl_file   : (data1) 14
│ │ │      <538>   DW_AT_decl_line   : (data1) 113
│ │ │      <539>   DW_AT_decl_column : (data1) 21
│ │ │      <53a>   DW_AT_type        : (ref4) <0x156d>
│ │ │      <53e>   DW_AT_data_member_location: (data1) 72
│ │ │   <2><53f>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <540>   DW_AT_name        : (strp) (offset: 0xc70): m_traverse
│ │ │ +    <540>   DW_AT_name        : (strp) (offset: 0xc84): m_traverse
│ │ │      <544>   DW_AT_decl_file   : (data1) 14
│ │ │      <545>   DW_AT_decl_line   : (data1) 114
│ │ │      <546>   DW_AT_decl_column : (data1) 16
│ │ │      <547>   DW_AT_type        : (ref4) <0xf06>, traverseproc
│ │ │      <54b>   DW_AT_data_member_location: (data1) 80
│ │ │   <2><54c>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <54d>   DW_AT_name        : (strp) (offset: 0x3b6): m_clear
│ │ │      <551>   DW_AT_decl_file   : (data1) 14
│ │ │      <552>   DW_AT_decl_line   : (data1) 115
│ │ │      <553>   DW_AT_decl_column : (data1) 11
│ │ │      <554>   DW_AT_type        : (ref4) <0xdfc>, inquiry
│ │ │      <558>   DW_AT_data_member_location: (data1) 88
│ │ │   <2><559>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <55a>   DW_AT_name        : (strp) (offset: 0x6e5): m_free
│ │ │ +    <55a>   DW_AT_name        : (strp) (offset: 0x6f9): m_free
│ │ │      <55e>   DW_AT_decl_file   : (data1) 14
│ │ │      <55f>   DW_AT_decl_line   : (data1) 116
│ │ │      <560>   DW_AT_decl_column : (data1) 12
│ │ │      <561>   DW_AT_type        : (ref4) <0xf31>, freefunc
│ │ │      <565>   DW_AT_data_member_location: (data1) 96
│ │ │   <2><566>: Abbrev Number: 0
│ │ │   <1><567>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ @@ -828,15 +828,15 @@
│ │ │      <62a>   DW_AT_name        : (string) doc
│ │ │      <62e>   DW_AT_decl_file   : (data1) 16
│ │ │      <62f>   DW_AT_decl_line   : (data1) 15
│ │ │      <630>   DW_AT_decl_column : (data1) 17
│ │ │      <631>   DW_AT_type        : (ref4) <0x10f6>
│ │ │      <635>   DW_AT_data_member_location: (data1) 24
│ │ │   <2><636>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <637>   DW_AT_name        : (strp) (offset: 0x8a8): closure
│ │ │ +    <637>   DW_AT_name        : (strp) (offset: 0x8bc): closure
│ │ │      <63b>   DW_AT_decl_file   : (data1) 16
│ │ │      <63c>   DW_AT_decl_line   : (data1) 16
│ │ │      <63d>   DW_AT_decl_column : (data1) 11
│ │ │      <63e>   DW_AT_type        : (ref4) <0x3a3>
│ │ │      <642>   DW_AT_data_member_location: (data1) 32
│ │ │   <2><643>: Abbrev Number: 0
│ │ │   <1><644>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ @@ -909,28 +909,28 @@
│ │ │      <6c3>   DW_AT_decl_file   : (data1) 4
│ │ │      <6c4>   DW_AT_decl_line   : (data1) 144
│ │ │      <6c5>   DW_AT_decl_column : (data1) 19
│ │ │      <6c6>   DW_AT_type        : (ref4) <0xd55>
│ │ │      <6ca>   DW_AT_data_member_location: (data1) 8
│ │ │   <2><6cb>: Abbrev Number: 0
│ │ │   <1><6cc>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ -    <6cd>   DW_AT_name        : (strp) (offset: 0xbb1): PyTypeObject
│ │ │ +    <6cd>   DW_AT_name        : (strp) (offset: 0xbc5): PyTypeObject
│ │ │      <6d1>   DW_AT_decl_file   : (data1) 13
│ │ │      <6d2>   DW_AT_decl_line   : (data1) 20
│ │ │      <6d3>   DW_AT_decl_column : (data1) 28
│ │ │      <6d4>   DW_AT_type        : (ref4) <0x6d8>, _typeobject
│ │ │   <1><6d8>: Abbrev Number: 73 (DW_TAG_structure_type)
│ │ │      <6d9>   DW_AT_name        : (strp) (offset: 0xd9d): _typeobject
│ │ │      <6dd>   DW_AT_byte_size   : (data2) 416
│ │ │      <6df>   DW_AT_decl_file   : (data1) 17
│ │ │      <6e0>   DW_AT_decl_line   : (data1) 148
│ │ │      <6e1>   DW_AT_decl_column : (data1) 8
│ │ │      <6e2>   DW_AT_sibling     : (ref4) <0x993>
│ │ │   <2><6e6>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <6e7>   DW_AT_name        : (strp) (offset: 0x760): ob_base
│ │ │ +    <6e7>   DW_AT_name        : (strp) (offset: 0x774): ob_base
│ │ │      <6eb>   DW_AT_decl_file   : (data1) 17
│ │ │      <6ec>   DW_AT_decl_line   : (data1) 149
│ │ │      <6ed>   DW_AT_decl_column : (data1) 5
│ │ │      <6ee>   DW_AT_type        : (ref4) <0xd7e>, PyVarObject
│ │ │      <6f2>   DW_AT_data_member_location: (data1) 0
│ │ │   <2><6f3>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <6f4>   DW_AT_name        : (strp) (offset: 0x416): tp_name
│ │ │ @@ -964,29 +964,29 @@
│ │ │      <728>   DW_AT_name        : (strp) (offset: 0x17d7): tp_vectorcall_offset
│ │ │      <72c>   DW_AT_decl_file   : (data1) 17
│ │ │      <72d>   DW_AT_decl_line   : (data1) 156
│ │ │      <72e>   DW_AT_decl_column : (data1) 16
│ │ │      <72f>   DW_AT_type        : (ref4) <0x4c0>, Py_ssize_t, ssize_t, __ssize_t, long int
│ │ │      <733>   DW_AT_data_member_location: (data1) 56
│ │ │   <2><734>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <735>   DW_AT_name        : (strp) (offset: 0x6f4): tp_getattr
│ │ │ +    <735>   DW_AT_name        : (strp) (offset: 0x708): tp_getattr
│ │ │      <739>   DW_AT_decl_file   : (data1) 17
│ │ │      <73a>   DW_AT_decl_line   : (data1) 157
│ │ │      <73b>   DW_AT_decl_column : (data1) 17
│ │ │      <73c>   DW_AT_type        : (ref4) <0xf6b>, getattrfunc
│ │ │      <740>   DW_AT_data_member_location: (data1) 64
│ │ │   <2><741>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <742>   DW_AT_name        : (strp) (offset: 0x1724): tp_setattr
│ │ │      <746>   DW_AT_decl_file   : (data1) 17
│ │ │      <747>   DW_AT_decl_line   : (data1) 158
│ │ │      <748>   DW_AT_decl_column : (data1) 17
│ │ │      <749>   DW_AT_type        : (ref4) <0xf9e>, setattrfunc
│ │ │      <74d>   DW_AT_data_member_location: (data1) 72
│ │ │   <2><74e>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <74f>   DW_AT_name        : (strp) (offset: 0x84f): tp_as_async
│ │ │ +    <74f>   DW_AT_name        : (strp) (offset: 0x863): tp_as_async
│ │ │      <753>   DW_AT_decl_file   : (data1) 17
│ │ │      <754>   DW_AT_decl_line   : (data1) 159
│ │ │      <755>   DW_AT_decl_column : (data1) 21
│ │ │      <756>   DW_AT_type        : (ref4) <0x1494>
│ │ │      <75a>   DW_AT_data_member_location: (data1) 80
│ │ │   <2><75b>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <75c>   DW_AT_name        : (strp) (offset: 0x1381): tp_repr
│ │ │ @@ -1034,22 +1034,22 @@
│ │ │      <7aa>   DW_AT_name        : (strp) (offset: 0x1684): tp_str
│ │ │      <7ae>   DW_AT_decl_file   : (data1) 17
│ │ │      <7af>   DW_AT_decl_line   : (data1) 173
│ │ │      <7b0>   DW_AT_decl_column : (data1) 14
│ │ │      <7b1>   DW_AT_type        : (ref4) <0xfd6>, reprfunc
│ │ │      <7b5>   DW_AT_data_member_location: (data1) 136
│ │ │   <2><7b6>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <7b7>   DW_AT_name        : (strp) (offset: 0x83a): tp_getattro
│ │ │ +    <7b7>   DW_AT_name        : (strp) (offset: 0x84e): tp_getattro
│ │ │      <7bb>   DW_AT_decl_file   : (data1) 17
│ │ │      <7bc>   DW_AT_decl_line   : (data1) 174
│ │ │      <7bd>   DW_AT_decl_column : (data1) 18
│ │ │      <7be>   DW_AT_type        : (ref4) <0xf91>, getattrofunc
│ │ │      <7c2>   DW_AT_data_member_location: (data1) 144
│ │ │   <2><7c3>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <7c4>   DW_AT_name        : (strp) (offset: 0x983): tp_setattro
│ │ │ +    <7c4>   DW_AT_name        : (strp) (offset: 0x997): tp_setattro
│ │ │      <7c8>   DW_AT_decl_file   : (data1) 17
│ │ │      <7c9>   DW_AT_decl_line   : (data1) 175
│ │ │      <7ca>   DW_AT_decl_column : (data1) 18
│ │ │      <7cb>   DW_AT_type        : (ref4) <0xfc9>, setattrofunc
│ │ │      <7cf>   DW_AT_data_member_location: (data1) 152
│ │ │   <2><7d0>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <7d1>   DW_AT_name        : (strp) (offset: 0xffc): tp_as_buffer
│ │ │ @@ -1090,36 +1090,36 @@
│ │ │      <812>   DW_AT_name        : (strp) (offset: 0xe01): tp_richcompare
│ │ │      <816>   DW_AT_decl_file   : (data1) 17
│ │ │      <817>   DW_AT_decl_line   : (data1) 194
│ │ │      <818>   DW_AT_decl_column : (data1) 17
│ │ │      <819>   DW_AT_type        : (ref4) <0x1004>, richcmpfunc
│ │ │      <81d>   DW_AT_data_member_location: (data1) 200
│ │ │   <2><81e>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <81f>   DW_AT_name        : (strp) (offset: 0x88d): tp_weaklistoffset
│ │ │ +    <81f>   DW_AT_name        : (strp) (offset: 0x8a1): tp_weaklistoffset
│ │ │      <823>   DW_AT_decl_file   : (data1) 17
│ │ │      <824>   DW_AT_decl_line   : (data1) 197
│ │ │      <825>   DW_AT_decl_column : (data1) 16
│ │ │      <826>   DW_AT_type        : (ref4) <0x4c0>, Py_ssize_t, ssize_t, __ssize_t, long int
│ │ │      <82a>   DW_AT_data_member_location: (data1) 208
│ │ │   <2><82b>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <82c>   DW_AT_name        : (strp) (offset: 0x793): tp_iter
│ │ │ +    <82c>   DW_AT_name        : (strp) (offset: 0x7a7): tp_iter
│ │ │      <830>   DW_AT_decl_file   : (data1) 17
│ │ │      <831>   DW_AT_decl_line   : (data1) 200
│ │ │      <832>   DW_AT_decl_column : (data1) 17
│ │ │      <833>   DW_AT_type        : (ref4) <0x102f>, getiterfunc
│ │ │      <837>   DW_AT_data_member_location: (data1) 216
│ │ │   <2><838>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <839>   DW_AT_name        : (strp) (offset: 0x881): tp_iternext
│ │ │ +    <839>   DW_AT_name        : (strp) (offset: 0x895): tp_iternext
│ │ │      <83d>   DW_AT_decl_file   : (data1) 17
│ │ │      <83e>   DW_AT_decl_line   : (data1) 201
│ │ │      <83f>   DW_AT_decl_column : (data1) 18
│ │ │      <840>   DW_AT_type        : (ref4) <0x103c>, iternextfunc
│ │ │      <844>   DW_AT_data_member_location: (data1) 224
│ │ │   <2><845>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <846>   DW_AT_name        : (strp) (offset: 0xb8c): tp_methods
│ │ │ +    <846>   DW_AT_name        : (strp) (offset: 0xba0): tp_methods
│ │ │      <84a>   DW_AT_decl_file   : (data1) 17
│ │ │      <84b>   DW_AT_decl_line   : (data1) 204
│ │ │      <84c>   DW_AT_decl_column : (data1) 18
│ │ │      <84d>   DW_AT_type        : (ref4) <0x14ad>
│ │ │      <851>   DW_AT_data_member_location: (data1) 232
│ │ │   <2><852>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <853>   DW_AT_name        : (strp) (offset: 0xee6): tp_members
│ │ │ @@ -1132,15 +1132,15 @@
│ │ │      <860>   DW_AT_name        : (strp) (offset: 0x2ee): tp_getset
│ │ │      <864>   DW_AT_decl_file   : (data1) 17
│ │ │      <865>   DW_AT_decl_line   : (data1) 206
│ │ │      <866>   DW_AT_decl_column : (data1) 18
│ │ │      <867>   DW_AT_type        : (ref4) <0x14b7>
│ │ │      <86b>   DW_AT_data_member_location: (data1) 248
│ │ │   <2><86c>: Abbrev Number: 9 (DW_TAG_member)
│ │ │ -    <86d>   DW_AT_name        : (strp) (offset: 0x86c): tp_base
│ │ │ +    <86d>   DW_AT_name        : (strp) (offset: 0x880): tp_base
│ │ │      <871>   DW_AT_decl_file   : (data1) 17
│ │ │      <872>   DW_AT_decl_line   : (data1) 208
│ │ │      <873>   DW_AT_decl_column : (data1) 19
│ │ │      <874>   DW_AT_type        : (ref4) <0xd55>
│ │ │      <878>   DW_AT_data_member_location: (data2) 256
│ │ │   <2><87a>: Abbrev Number: 9 (DW_TAG_member)
│ │ │      <87b>   DW_AT_name        : (strp) (offset: 0x1609): tp_dict
│ │ │ @@ -1174,15 +1174,15 @@
│ │ │      <8b3>   DW_AT_name        : (strp) (offset: 0x48c): tp_init
│ │ │      <8b7>   DW_AT_decl_file   : (data1) 17
│ │ │      <8b8>   DW_AT_decl_line   : (data1) 213
│ │ │      <8b9>   DW_AT_decl_column : (data1) 14
│ │ │      <8ba>   DW_AT_type        : (ref4) <0x1063>, initproc
│ │ │      <8be>   DW_AT_data_member_location: (data2) 296
│ │ │   <2><8c0>: Abbrev Number: 9 (DW_TAG_member)
│ │ │ -    <8c1>   DW_AT_name        : (strp) (offset: 0xb2e): tp_alloc
│ │ │ +    <8c1>   DW_AT_name        : (strp) (offset: 0xb42): tp_alloc
│ │ │      <8c5>   DW_AT_decl_file   : (data1) 17
│ │ │      <8c6>   DW_AT_decl_line   : (data1) 214
│ │ │      <8c7>   DW_AT_decl_column : (data1) 15
│ │ │      <8c8>   DW_AT_type        : (ref4) <0x109b>, allocfunc
│ │ │      <8cc>   DW_AT_data_member_location: (data2) 304
│ │ │   <2><8ce>: Abbrev Number: 9 (DW_TAG_member)
│ │ │      <8cf>   DW_AT_name        : (strp) (offset: 0x1745): tp_new
│ │ │ @@ -1209,29 +1209,29 @@
│ │ │      <8f9>   DW_AT_name        : (strp) (offset: 0x1338): tp_bases
│ │ │      <8fd>   DW_AT_decl_file   : (data1) 17
│ │ │      <8fe>   DW_AT_decl_line   : (data1) 218
│ │ │      <8ff>   DW_AT_decl_column : (data1) 15
│ │ │      <900>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <904>   DW_AT_data_member_location: (data2) 336
│ │ │   <2><906>: Abbrev Number: 9 (DW_TAG_member)
│ │ │ -    <907>   DW_AT_name        : (strp) (offset: 0xb5d): tp_mro
│ │ │ +    <907>   DW_AT_name        : (strp) (offset: 0xb71): tp_mro
│ │ │      <90b>   DW_AT_decl_file   : (data1) 17
│ │ │      <90c>   DW_AT_decl_line   : (data1) 219
│ │ │      <90d>   DW_AT_decl_column : (data1) 15
│ │ │      <90e>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <912>   DW_AT_data_member_location: (data2) 344
│ │ │   <2><914>: Abbrev Number: 9 (DW_TAG_member)
│ │ │ -    <915>   DW_AT_name        : (strp) (offset: 0x91d): tp_cache
│ │ │ +    <915>   DW_AT_name        : (strp) (offset: 0x931): tp_cache
│ │ │      <919>   DW_AT_decl_file   : (data1) 17
│ │ │      <91a>   DW_AT_decl_line   : (data1) 220
│ │ │      <91b>   DW_AT_decl_column : (data1) 15
│ │ │      <91c>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <920>   DW_AT_data_member_location: (data2) 352
│ │ │   <2><922>: Abbrev Number: 9 (DW_TAG_member)
│ │ │ -    <923>   DW_AT_name        : (strp) (offset: 0xba3): tp_subclasses
│ │ │ +    <923>   DW_AT_name        : (strp) (offset: 0xbb7): tp_subclasses
│ │ │      <927>   DW_AT_decl_file   : (data1) 17
│ │ │      <928>   DW_AT_decl_line   : (data1) 221
│ │ │      <929>   DW_AT_decl_column : (data1) 11
│ │ │      <92a>   DW_AT_type        : (ref4) <0x3a3>
│ │ │      <92e>   DW_AT_data_member_location: (data2) 360
│ │ │   <2><930>: Abbrev Number: 9 (DW_TAG_member)
│ │ │      <931>   DW_AT_name        : (strp) (offset: 0x601): tp_weaklist
│ │ │ @@ -1258,15 +1258,15 @@
│ │ │      <95b>   DW_AT_name        : (strp) (offset: 0x1854): tp_finalize
│ │ │      <95f>   DW_AT_decl_file   : (data1) 17
│ │ │      <960>   DW_AT_decl_line   : (data1) 230
│ │ │      <961>   DW_AT_decl_column : (data1) 16
│ │ │      <962>   DW_AT_type        : (ref4) <0xf4e>, destructor
│ │ │      <966>   DW_AT_data_member_location: (data2) 392
│ │ │   <2><968>: Abbrev Number: 9 (DW_TAG_member)
│ │ │ -    <969>   DW_AT_name        : (strp) (offset: 0x90f): tp_vectorcall
│ │ │ +    <969>   DW_AT_name        : (strp) (offset: 0x923): tp_vectorcall
│ │ │      <96d>   DW_AT_decl_file   : (data1) 17
│ │ │      <96e>   DW_AT_decl_line   : (data1) 231
│ │ │      <96f>   DW_AT_decl_column : (data1) 20
│ │ │      <970>   DW_AT_type        : (ref4) <0x10c1>, vectorcallfunc
│ │ │      <974>   DW_AT_data_member_location: (data2) 400
│ │ │   <2><976>: Abbrev Number: 9 (DW_TAG_member)
│ │ │      <977>   DW_AT_name        : (strp) (offset: 0x663): tp_watched
│ │ │ @@ -1316,29 +1316,29 @@
│ │ │      <9cc>   DW_AT_name        : (strp) (offset: 0x11a9): next
│ │ │      <9d0>   DW_AT_decl_file   : (data1) 18
│ │ │      <9d1>   DW_AT_decl_line   : (data1) 70
│ │ │      <9d2>   DW_AT_decl_column : (data1) 20
│ │ │      <9d3>   DW_AT_type        : (ref4) <0x16ee>
│ │ │      <9d7>   DW_AT_data_member_location: (data1) 8
│ │ │   <2><9d8>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <9d9>   DW_AT_name        : (strp) (offset: 0x908): interp
│ │ │ +    <9d9>   DW_AT_name        : (strp) (offset: 0x91c): interp
│ │ │      <9dd>   DW_AT_decl_file   : (data1) 18
│ │ │      <9de>   DW_AT_decl_line   : (data1) 71
│ │ │      <9df>   DW_AT_decl_column : (data1) 25
│ │ │      <9e0>   DW_AT_type        : (ref4) <0x16f3>
│ │ │      <9e4>   DW_AT_data_member_location: (data1) 16
│ │ │   <2><9e5>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <9e6>   DW_AT_name        : (strp) (offset: 0x8c4): eval_breaker
│ │ │ +    <9e6>   DW_AT_name        : (strp) (offset: 0x8d8): eval_breaker
│ │ │      <9ea>   DW_AT_decl_file   : (data1) 18
│ │ │      <9eb>   DW_AT_decl_line   : (data1) 76
│ │ │      <9ec>   DW_AT_decl_column : (data1) 15
│ │ │      <9ed>   DW_AT_type        : (ref4) <0x472>, uintptr_t, long unsigned int
│ │ │      <9f1>   DW_AT_data_member_location: (data1) 24
│ │ │   <2><9f2>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <9f3>   DW_AT_name        : (strp) (offset: 0xc7b): _status
│ │ │ +    <9f3>   DW_AT_name        : (strp) (offset: 0xc8f): _status
│ │ │      <9f7>   DW_AT_decl_file   : (data1) 18
│ │ │      <9f8>   DW_AT_decl_line   : (data1) 101
│ │ │      <9f9>   DW_AT_decl_column : (data1) 7
│ │ │      <9fa>   DW_AT_type        : (ref4) <0x168c>
│ │ │      <9fe>   DW_AT_data_member_location: (data1) 32
│ │ │   <2><9ff>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <a00>   DW_AT_name        : (strp) (offset: 0xe79): holds_gil
│ │ │ @@ -1351,36 +1351,36 @@
│ │ │      <a0d>   DW_AT_name        : (strp) (offset: 0x1998): _whence
│ │ │      <a11>   DW_AT_decl_file   : (data1) 18
│ │ │      <a12>   DW_AT_decl_line   : (data1) 115
│ │ │      <a13>   DW_AT_decl_column : (data1) 9
│ │ │      <a14>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <a18>   DW_AT_data_member_location: (data1) 40
│ │ │   <2><a19>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <a1a>   DW_AT_name        : (strp) (offset: 0x92a): state
│ │ │ +    <a1a>   DW_AT_name        : (strp) (offset: 0x93e): state
│ │ │      <a1e>   DW_AT_decl_file   : (data1) 18
│ │ │      <a1f>   DW_AT_decl_line   : (data1) 119
│ │ │      <a20>   DW_AT_decl_column : (data1) 9
│ │ │      <a21>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <a25>   DW_AT_data_member_location: (data1) 44
│ │ │   <2><a26>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <a27>   DW_AT_name        : (strp) (offset: 0x98f): py_recursion_remaining
│ │ │ +    <a27>   DW_AT_name        : (strp) (offset: 0x9a3): py_recursion_remaining
│ │ │      <a2b>   DW_AT_decl_file   : (data1) 18
│ │ │      <a2c>   DW_AT_decl_line   : (data1) 121
│ │ │      <a2d>   DW_AT_decl_column : (data1) 9
│ │ │      <a2e>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <a32>   DW_AT_data_member_location: (data1) 48
│ │ │   <2><a33>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <a34>   DW_AT_name        : (strp) (offset: 0x7fc): py_recursion_limit
│ │ │ +    <a34>   DW_AT_name        : (strp) (offset: 0x810): py_recursion_limit
│ │ │      <a38>   DW_AT_decl_file   : (data1) 18
│ │ │      <a39>   DW_AT_decl_line   : (data1) 122
│ │ │      <a3a>   DW_AT_decl_column : (data1) 9
│ │ │      <a3b>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <a3f>   DW_AT_data_member_location: (data1) 52
│ │ │   <2><a40>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <a41>   DW_AT_name        : (strp) (offset: 0xbe3): recursion_headroom
│ │ │ +    <a41>   DW_AT_name        : (strp) (offset: 0xbf7): recursion_headroom
│ │ │      <a45>   DW_AT_decl_file   : (data1) 18
│ │ │      <a46>   DW_AT_decl_line   : (data1) 123
│ │ │      <a47>   DW_AT_decl_column : (data1) 9
│ │ │      <a48>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <a4c>   DW_AT_data_member_location: (data1) 56
│ │ │   <2><a4d>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <a4e>   DW_AT_name        : (strp) (offset: 0xd95): tracing
│ │ │ @@ -1477,22 +1477,22 @@
│ │ │      <af7>   DW_AT_name        : (strp) (offset: 0x579): native_thread_id
│ │ │      <afb>   DW_AT_decl_file   : (data1) 18
│ │ │      <afc>   DW_AT_decl_line   : (data1) 158
│ │ │      <afd>   DW_AT_decl_column : (data1) 19
│ │ │      <afe>   DW_AT_type        : (ref4) <0x37a>, long unsigned int
│ │ │      <b02>   DW_AT_data_member_location: (data1) 160
│ │ │   <2><b03>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <b04>   DW_AT_name        : (strp) (offset: 0xb37): delete_later
│ │ │ +    <b04>   DW_AT_name        : (strp) (offset: 0xb4b): delete_later
│ │ │      <b08>   DW_AT_decl_file   : (data1) 18
│ │ │      <b09>   DW_AT_decl_line   : (data1) 160
│ │ │      <b0a>   DW_AT_decl_column : (data1) 15
│ │ │      <b0b>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <b0f>   DW_AT_data_member_location: (data1) 168
│ │ │   <2><b10>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <b11>   DW_AT_name        : (strp) (offset: 0x85b): critical_section
│ │ │ +    <b11>   DW_AT_name        : (strp) (offset: 0x86f): critical_section
│ │ │      <b15>   DW_AT_decl_file   : (data1) 18
│ │ │      <b16>   DW_AT_decl_line   : (data1) 167
│ │ │      <b17>   DW_AT_decl_column : (data1) 15
│ │ │      <b18>   DW_AT_type        : (ref4) <0x472>, uintptr_t, long unsigned int
│ │ │      <b1c>   DW_AT_data_member_location: (data1) 176
│ │ │   <2><b1d>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <b1e>   DW_AT_name        : (strp) (offset: 0x1258): coroutine_origin_tracking_depth
│ │ │ @@ -1554,22 +1554,22 @@
│ │ │      <b85>   DW_AT_name        : (strp) (offset: 0x1403): datastack_limit
│ │ │      <b89>   DW_AT_decl_file   : (data1) 18
│ │ │      <b8a>   DW_AT_decl_line   : (data1) 182
│ │ │      <b8b>   DW_AT_decl_column : (data1) 16
│ │ │      <b8c>   DW_AT_type        : (ref4) <0x1415>
│ │ │      <b90>   DW_AT_data_member_location: (data1) 248
│ │ │   <2><b91>: Abbrev Number: 9 (DW_TAG_member)
│ │ │ -    <b92>   DW_AT_name        : (strp) (offset: 0x926): exc_state
│ │ │ +    <b92>   DW_AT_name        : (strp) (offset: 0x93a): exc_state
│ │ │      <b96>   DW_AT_decl_file   : (data1) 18
│ │ │      <b97>   DW_AT_decl_line   : (data1) 197
│ │ │      <b98>   DW_AT_decl_column : (data1) 22
│ │ │      <b99>   DW_AT_type        : (ref4) <0x162d>, _PyErr_StackItem, _err_stackitem
│ │ │      <b9d>   DW_AT_data_member_location: (data2) 256
│ │ │   <2><b9f>: Abbrev Number: 9 (DW_TAG_member)
│ │ │ -    <ba0>   DW_AT_name        : (strp) (offset: 0xaef): current_executor
│ │ │ +    <ba0>   DW_AT_name        : (strp) (offset: 0xb03): current_executor
│ │ │      <ba4>   DW_AT_decl_file   : (data1) 18
│ │ │      <ba5>   DW_AT_decl_line   : (data1) 199
│ │ │      <ba6>   DW_AT_decl_column : (data1) 15
│ │ │      <ba7>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <bab>   DW_AT_data_member_location: (data2) 272
│ │ │   <2><bad>: Abbrev Number: 9 (DW_TAG_member)
│ │ │      <bae>   DW_AT_name        : (strp) (offset: 0x19ac): dict_global_version
│ │ │ @@ -1705,15 +1705,15 @@
│ │ │      <c9f>   DW_AT_type        : (ref4) <0x69f>, PyObject, _object
│ │ │   <1><ca3>: Abbrev Number: 53 (DW_TAG_const_type)
│ │ │      <ca4>   DW_AT_type        : (ref4) <0xc9e>
│ │ │   <1><ca8>: Abbrev Number: 5 (DW_TAG_pointer_type)
│ │ │      <ca9>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <ca9>   DW_AT_type        : (ref4) <0x4c0>, Py_ssize_t, ssize_t, __ssize_t, long int
│ │ │   <1><cad>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ -    <cae>   DW_AT_name        : (strp) (offset: 0xcd1): Py_buffer
│ │ │ +    <cae>   DW_AT_name        : (strp) (offset: 0xce5): Py_buffer
│ │ │      <cb2>   DW_AT_decl_file   : (data1) 19
│ │ │      <cb3>   DW_AT_decl_line   : (data1) 33
│ │ │      <cb4>   DW_AT_decl_column : (data1) 3
│ │ │      <cb5>   DW_AT_type        : (ref4) <0xc05>
│ │ │   <1><cb9>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │      <cba>   DW_AT_name        : (strp) (offset: 0x17c2): getbufferproc
│ │ │      <cbe>   DW_AT_decl_file   : (data1) 19
│ │ │ @@ -1734,15 +1734,15 @@
│ │ │   <2><cdd>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <cde>   DW_AT_type        : (ref4) <0x381>, int
│ │ │   <2><ce2>: Abbrev Number: 0
│ │ │   <1><ce3>: Abbrev Number: 5 (DW_TAG_pointer_type)
│ │ │      <ce4>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <ce4>   DW_AT_type        : (ref4) <0xcad>, Py_buffer
│ │ │   <1><ce8>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ -    <ce9>   DW_AT_name        : (strp) (offset: 0x8f6): releasebufferproc
│ │ │ +    <ce9>   DW_AT_name        : (strp) (offset: 0x90a): releasebufferproc
│ │ │      <ced>   DW_AT_decl_file   : (data1) 19
│ │ │      <cee>   DW_AT_decl_line   : (data1) 36
│ │ │      <cef>   DW_AT_decl_column : (data1) 16
│ │ │      <cf0>   DW_AT_type        : (ref4) <0xcf4>
│ │ │   <1><cf4>: Abbrev Number: 5 (DW_TAG_pointer_type)
│ │ │      <cf5>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <cf5>   DW_AT_type        : (ref4) <0xcf9>
│ │ │ @@ -1787,15 +1787,15 @@
│ │ │      <d3b>   DW_AT_byte_size   : (data1) 8
│ │ │      <d3c>   DW_AT_decl_file   : (data1) 4
│ │ │      <d3d>   DW_AT_decl_line   : (data1) 122
│ │ │      <d3e>   DW_AT_decl_column : (data1) 5
│ │ │      <d3f>   DW_AT_export_symbols: (flag_present) 1
│ │ │      <d3f>   DW_AT_sibling     : (ref4) <0xd55>
│ │ │   <2><d43>: Abbrev Number: 78 (DW_TAG_member)
│ │ │ -    <d44>   DW_AT_name        : (strp) (offset: 0xcfd): ob_refcnt_full
│ │ │ +    <d44>   DW_AT_name        : (strp) (offset: 0xd11): ob_refcnt_full
│ │ │      <d48>   DW_AT_decl_file   : (data1) 4
│ │ │      <d49>   DW_AT_decl_line   : (data1) 124
│ │ │      <d4a>   DW_AT_decl_column : (data1) 20
│ │ │      <d4b>   DW_AT_type        : (ref4) <0x442>, int64_t, __int64_t, long int
│ │ │   <2><d4f>: Abbrev Number: 79 (DW_TAG_member)
│ │ │      <d50>   DW_AT_type        : (ref4) <0xd09>
│ │ │   <2><d54>: Abbrev Number: 0
│ │ │ @@ -1805,15 +1805,15 @@
│ │ │   <1><d5a>: Abbrev Number: 28 (DW_TAG_structure_type)
│ │ │      <d5b>   DW_AT_byte_size   : (data1) 24
│ │ │      <d5c>   DW_AT_decl_file   : (data1) 4
│ │ │      <d5d>   DW_AT_decl_line   : (data1) 169
│ │ │      <d5e>   DW_AT_decl_column : (data1) 9
│ │ │      <d5f>   DW_AT_sibling     : (ref4) <0xd7e>
│ │ │   <2><d63>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <d64>   DW_AT_name        : (strp) (offset: 0x760): ob_base
│ │ │ +    <d64>   DW_AT_name        : (strp) (offset: 0x774): ob_base
│ │ │      <d68>   DW_AT_decl_file   : (data1) 4
│ │ │      <d69>   DW_AT_decl_line   : (data1) 170
│ │ │      <d6a>   DW_AT_decl_column : (data1) 14
│ │ │      <d6b>   DW_AT_type        : (ref4) <0x69f>, PyObject, _object
│ │ │      <d6f>   DW_AT_data_member_location: (data1) 0
│ │ │   <2><d70>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <d71>   DW_AT_name        : (strp) (offset: 0x11e9): ob_size
│ │ │ @@ -1880,15 +1880,15 @@
│ │ │      <ded>   DW_AT_type        : (ref4) <0xc9e>
│ │ │   <2><df1>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <df2>   DW_AT_type        : (ref4) <0xc9e>
│ │ │   <2><df6>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <df7>   DW_AT_type        : (ref4) <0xc9e>
│ │ │   <2><dfb>: Abbrev Number: 0
│ │ │   <1><dfc>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │ -    <dfd>   DW_AT_name        : (strp) (offset: 0x8ee): inquiry
│ │ │ +    <dfd>   DW_AT_name        : (strp) (offset: 0x902): inquiry
│ │ │      <e01>   DW_AT_decl_file   : (data1) 4
│ │ │      <e02>   DW_AT_decl_line   : (data2) 339
│ │ │      <e04>   DW_AT_decl_column : (data1) 15
│ │ │      <e05>   DW_AT_type        : (ref4) <0xe09>
│ │ │   <1><e09>: Abbrev Number: 5 (DW_TAG_pointer_type)
│ │ │      <e0a>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <e0a>   DW_AT_type        : (ref4) <0xe0e>, int
│ │ │ @@ -2006,15 +2006,15 @@
│ │ │      <ef7>   DW_AT_sibling     : (ref4) <0xf06>
│ │ │   <2><efb>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <efc>   DW_AT_type        : (ref4) <0xc9e>
│ │ │   <2><f00>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <f01>   DW_AT_type        : (ref4) <0x3a3>
│ │ │   <2><f05>: Abbrev Number: 0
│ │ │   <1><f06>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │ -    <f07>   DW_AT_name        : (strp) (offset: 0xd0c): traverseproc
│ │ │ +    <f07>   DW_AT_name        : (strp) (offset: 0xd20): traverseproc
│ │ │      <f0b>   DW_AT_decl_file   : (data1) 4
│ │ │      <f0c>   DW_AT_decl_line   : (data2) 349
│ │ │      <f0e>   DW_AT_decl_column : (data1) 15
│ │ │      <f0f>   DW_AT_type        : (ref4) <0xf13>
│ │ │   <1><f13>: Abbrev Number: 5 (DW_TAG_pointer_type)
│ │ │      <f14>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <f14>   DW_AT_type        : (ref4) <0xf18>, int
│ │ │ @@ -2166,21 +2166,21 @@
│ │ │   <1><1049>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │      <104a>   DW_AT_name        : (strp) (offset: 0xf8e): descrgetfunc
│ │ │      <104e>   DW_AT_decl_file   : (data1) 4
│ │ │      <104f>   DW_AT_decl_line   : (data2) 363
│ │ │      <1051>   DW_AT_decl_column : (data1) 21
│ │ │      <1052>   DW_AT_type        : (ref4) <0xdde>
│ │ │   <1><1056>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │ -    <1057>   DW_AT_name        : (strp) (offset: 0x73b): descrsetfunc
│ │ │ +    <1057>   DW_AT_name        : (strp) (offset: 0x74f): descrsetfunc
│ │ │      <105b>   DW_AT_decl_file   : (data1) 4
│ │ │      <105c>   DW_AT_decl_line   : (data2) 364
│ │ │      <105e>   DW_AT_decl_column : (data1) 15
│ │ │      <105f>   DW_AT_type        : (ref4) <0xe9c>
│ │ │   <1><1063>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │ -    <1064>   DW_AT_name        : (strp) (offset: 0x846): initproc
│ │ │ +    <1064>   DW_AT_name        : (strp) (offset: 0x85a): initproc
│ │ │      <1068>   DW_AT_decl_file   : (data1) 4
│ │ │      <1069>   DW_AT_decl_line   : (data2) 365
│ │ │      <106b>   DW_AT_decl_column : (data1) 15
│ │ │      <106c>   DW_AT_type        : (ref4) <0xe9c>
│ │ │   <1><1070>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │      <1071>   DW_AT_name        : (strp) (offset: 0x1860): newfunc
│ │ │      <1075>   DW_AT_decl_file   : (data1) 4
│ │ │ @@ -2216,15 +2216,15 @@
│ │ │      <10b2>   DW_AT_sibling     : (ref4) <0x10c1>
│ │ │   <2><10b6>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <10b7>   DW_AT_type        : (ref4) <0xd55>
│ │ │   <2><10bb>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <10bc>   DW_AT_type        : (ref4) <0x4c0>, Py_ssize_t, ssize_t, __ssize_t, long int
│ │ │   <2><10c0>: Abbrev Number: 0
│ │ │   <1><10c1>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │ -    <10c2>   DW_AT_name        : (strp) (offset: 0x715): vectorcallfunc
│ │ │ +    <10c2>   DW_AT_name        : (strp) (offset: 0x729): vectorcallfunc
│ │ │      <10c6>   DW_AT_decl_file   : (data1) 4
│ │ │      <10c7>   DW_AT_decl_line   : (data2) 370
│ │ │      <10c9>   DW_AT_decl_column : (data1) 21
│ │ │      <10ca>   DW_AT_type        : (ref4) <0x10ce>
│ │ │   <1><10ce>: Abbrev Number: 5 (DW_TAG_pointer_type)
│ │ │      <10cf>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <10cf>   DW_AT_type        : (ref4) <0x10d3>
│ │ │ @@ -2252,21 +2252,21 @@
│ │ │      <10fd>   DW_AT_byte_size   : (implicit_const) 4
│ │ │      <10fd>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <1101>   DW_AT_decl_file   : (data1) 4
│ │ │      <1102>   DW_AT_decl_line   : (data2) 695
│ │ │      <1104>   DW_AT_decl_column : (implicit_const) 14
│ │ │      <1104>   DW_AT_sibling     : (ref4) <0x111b>
│ │ │   <2><1108>: Abbrev Number: 15 (DW_TAG_enumerator)
│ │ │ -    <1109>   DW_AT_name        : (strp) (offset: 0x93c): PYGEN_RETURN
│ │ │ +    <1109>   DW_AT_name        : (strp) (offset: 0x950): PYGEN_RETURN
│ │ │      <110d>   DW_AT_const_value : (data1) 0
│ │ │   <2><110e>: Abbrev Number: 80 (DW_TAG_enumerator)
│ │ │      <110f>   DW_AT_name        : (strp) (offset: 0xf63): PYGEN_ERROR
│ │ │      <1113>   DW_AT_const_value : (sdata) -1
│ │ │   <2><1114>: Abbrev Number: 15 (DW_TAG_enumerator)
│ │ │ -    <1115>   DW_AT_name        : (strp) (offset: 0xae4): PYGEN_NEXT
│ │ │ +    <1115>   DW_AT_name        : (strp) (offset: 0xaf8): PYGEN_NEXT
│ │ │      <1119>   DW_AT_const_value : (data1) 1
│ │ │   <2><111a>: Abbrev Number: 0
│ │ │   <1><111b>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │      <111c>   DW_AT_name        : (strp) (offset: 0x469): PySendResult
│ │ │      <1120>   DW_AT_decl_file   : (data1) 4
│ │ │      <1121>   DW_AT_decl_line   : (data2) 699
│ │ │      <1123>   DW_AT_decl_column : (data1) 3
│ │ │ @@ -2288,50 +2288,50 @@
│ │ │      <113f>   DW_AT_name        : (strp) (offset: 0x5be): nb_subtract
│ │ │      <1143>   DW_AT_decl_file   : (data1) 17
│ │ │      <1144>   DW_AT_decl_line   : (data1) 67
│ │ │      <1145>   DW_AT_decl_column : (data1) 16
│ │ │      <1146>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <114a>   DW_AT_data_member_location: (data1) 8
│ │ │   <2><114b>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <114c>   DW_AT_name        : (strp) (offset: 0x82e): nb_multiply
│ │ │ +    <114c>   DW_AT_name        : (strp) (offset: 0x842): nb_multiply
│ │ │      <1150>   DW_AT_decl_file   : (data1) 17
│ │ │      <1151>   DW_AT_decl_line   : (data1) 68
│ │ │      <1152>   DW_AT_decl_column : (data1) 16
│ │ │      <1153>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <1157>   DW_AT_data_member_location: (data1) 16
│ │ │   <2><1158>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <1159>   DW_AT_name        : (strp) (offset: 0xf23): nb_remainder
│ │ │      <115d>   DW_AT_decl_file   : (data1) 17
│ │ │      <115e>   DW_AT_decl_line   : (data1) 69
│ │ │      <115f>   DW_AT_decl_column : (data1) 16
│ │ │      <1160>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <1164>   DW_AT_data_member_location: (data1) 24
│ │ │   <2><1165>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <1166>   DW_AT_name        : (strp) (offset: 0xbf6): nb_divmod
│ │ │ +    <1166>   DW_AT_name        : (strp) (offset: 0xc0a): nb_divmod
│ │ │      <116a>   DW_AT_decl_file   : (data1) 17
│ │ │      <116b>   DW_AT_decl_line   : (data1) 70
│ │ │      <116c>   DW_AT_decl_column : (data1) 16
│ │ │      <116d>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <1171>   DW_AT_data_member_location: (data1) 32
│ │ │   <2><1172>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <1173>   DW_AT_name        : (strp) (offset: 0xd46): nb_power
│ │ │ +    <1173>   DW_AT_name        : (strp) (offset: 0xd5a): nb_power
│ │ │      <1177>   DW_AT_decl_file   : (data1) 17
│ │ │      <1178>   DW_AT_decl_line   : (data1) 71
│ │ │      <1179>   DW_AT_decl_column : (data1) 17
│ │ │      <117a>   DW_AT_type        : (ref4) <0xdd1>, ternaryfunc
│ │ │      <117e>   DW_AT_data_member_location: (data1) 40
│ │ │   <2><117f>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <1180>   DW_AT_name        : (strp) (offset: 0xd19): nb_negative
│ │ │ +    <1180>   DW_AT_name        : (strp) (offset: 0xd2d): nb_negative
│ │ │      <1184>   DW_AT_decl_file   : (data1) 17
│ │ │      <1185>   DW_AT_decl_line   : (data1) 72
│ │ │      <1186>   DW_AT_decl_column : (data1) 15
│ │ │      <1187>   DW_AT_type        : (ref4) <0xd8a>, unaryfunc
│ │ │      <118b>   DW_AT_data_member_location: (data1) 48
│ │ │   <2><118c>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <118d>   DW_AT_name        : (strp) (offset: 0x930): nb_positive
│ │ │ +    <118d>   DW_AT_name        : (strp) (offset: 0x944): nb_positive
│ │ │      <1191>   DW_AT_decl_file   : (data1) 17
│ │ │      <1192>   DW_AT_decl_line   : (data1) 73
│ │ │      <1193>   DW_AT_decl_column : (data1) 15
│ │ │      <1194>   DW_AT_type        : (ref4) <0xd8a>, unaryfunc
│ │ │      <1198>   DW_AT_data_member_location: (data1) 56
│ │ │   <2><1199>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <119a>   DW_AT_name        : (strp) (offset: 0xda9): nb_absolute
│ │ │ @@ -2344,15 +2344,15 @@
│ │ │      <11a7>   DW_AT_name        : (strp) (offset: 0x18ab): nb_bool
│ │ │      <11ab>   DW_AT_decl_file   : (data1) 17
│ │ │      <11ac>   DW_AT_decl_line   : (data1) 75
│ │ │      <11ad>   DW_AT_decl_column : (data1) 13
│ │ │      <11ae>   DW_AT_type        : (ref4) <0xdfc>, inquiry
│ │ │      <11b2>   DW_AT_data_member_location: (data1) 72
│ │ │   <2><11b3>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <11b4>   DW_AT_name        : (strp) (offset: 0xcc7): nb_invert
│ │ │ +    <11b4>   DW_AT_name        : (strp) (offset: 0xcdb): nb_invert
│ │ │      <11b8>   DW_AT_decl_file   : (data1) 17
│ │ │      <11b9>   DW_AT_decl_line   : (data1) 76
│ │ │      <11ba>   DW_AT_decl_column : (data1) 15
│ │ │      <11bb>   DW_AT_type        : (ref4) <0xd8a>, unaryfunc
│ │ │      <11bf>   DW_AT_data_member_location: (data1) 80
│ │ │   <2><11c0>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <11c1>   DW_AT_name        : (strp) (offset: 0x174c): nb_lshift
│ │ │ @@ -2379,15 +2379,15 @@
│ │ │      <11e8>   DW_AT_name        : (strp) (offset: 0x14d6): nb_xor
│ │ │      <11ec>   DW_AT_decl_file   : (data1) 17
│ │ │      <11ed>   DW_AT_decl_line   : (data1) 80
│ │ │      <11ee>   DW_AT_decl_column : (data1) 16
│ │ │      <11ef>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <11f3>   DW_AT_data_member_location: (data1) 112
│ │ │   <2><11f4>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <11f5>   DW_AT_name        : (strp) (offset: 0x79b): nb_or
│ │ │ +    <11f5>   DW_AT_name        : (strp) (offset: 0x7af): nb_or
│ │ │      <11f9>   DW_AT_decl_file   : (data1) 17
│ │ │      <11fa>   DW_AT_decl_line   : (data1) 81
│ │ │      <11fb>   DW_AT_decl_column : (data1) 16
│ │ │      <11fc>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <1200>   DW_AT_data_member_location: (data1) 120
│ │ │   <2><1201>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <1202>   DW_AT_name        : (strp) (offset: 0x1493): nb_int
│ │ │ @@ -2407,15 +2407,15 @@
│ │ │      <121c>   DW_AT_name        : (strp) (offset: 0x1467): nb_float
│ │ │      <1220>   DW_AT_decl_file   : (data1) 17
│ │ │      <1221>   DW_AT_decl_line   : (data1) 84
│ │ │      <1222>   DW_AT_decl_column : (data1) 15
│ │ │      <1223>   DW_AT_type        : (ref4) <0xd8a>, unaryfunc
│ │ │      <1227>   DW_AT_data_member_location: (data1) 144
│ │ │   <2><1228>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <1229>   DW_AT_name        : (strp) (offset: 0x72c): nb_inplace_add
│ │ │ +    <1229>   DW_AT_name        : (strp) (offset: 0x740): nb_inplace_add
│ │ │      <122d>   DW_AT_decl_file   : (data1) 17
│ │ │      <122e>   DW_AT_decl_line   : (data1) 86
│ │ │      <122f>   DW_AT_decl_column : (data1) 16
│ │ │      <1230>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <1234>   DW_AT_data_member_location: (data1) 152
│ │ │   <2><1235>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <1236>   DW_AT_name        : (strp) (offset: 0x120e): nb_inplace_subtract
│ │ │ @@ -2428,15 +2428,15 @@
│ │ │      <1243>   DW_AT_name        : (strp) (offset: 0x1840): nb_inplace_multiply
│ │ │      <1247>   DW_AT_decl_file   : (data1) 17
│ │ │      <1248>   DW_AT_decl_line   : (data1) 88
│ │ │      <1249>   DW_AT_decl_column : (data1) 16
│ │ │      <124a>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <124e>   DW_AT_data_member_location: (data1) 168
│ │ │   <2><124f>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <1250>   DW_AT_name        : (strp) (offset: 0x7b8): nb_inplace_remainder
│ │ │ +    <1250>   DW_AT_name        : (strp) (offset: 0x7cc): nb_inplace_remainder
│ │ │      <1254>   DW_AT_decl_file   : (data1) 17
│ │ │      <1255>   DW_AT_decl_line   : (data1) 89
│ │ │      <1256>   DW_AT_decl_column : (data1) 16
│ │ │      <1257>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <125b>   DW_AT_data_member_location: (data1) 176
│ │ │   <2><125c>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <125d>   DW_AT_name        : (strp) (offset: 0x113e): nb_inplace_power
│ │ │ @@ -2463,15 +2463,15 @@
│ │ │      <1284>   DW_AT_name        : (strp) (offset: 0x104b): nb_inplace_and
│ │ │      <1288>   DW_AT_decl_file   : (data1) 17
│ │ │      <1289>   DW_AT_decl_line   : (data1) 93
│ │ │      <128a>   DW_AT_decl_column : (data1) 16
│ │ │      <128b>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <128f>   DW_AT_data_member_location: (data1) 208
│ │ │   <2><1290>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <1291>   DW_AT_name        : (strp) (offset: 0x6ff): nb_inplace_xor
│ │ │ +    <1291>   DW_AT_name        : (strp) (offset: 0x713): nb_inplace_xor
│ │ │      <1295>   DW_AT_decl_file   : (data1) 17
│ │ │      <1296>   DW_AT_decl_line   : (data1) 94
│ │ │      <1297>   DW_AT_decl_column : (data1) 16
│ │ │      <1298>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <129c>   DW_AT_data_member_location: (data1) 216
│ │ │   <2><129d>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <129e>   DW_AT_name        : (strp) (offset: 0xfe2): nb_inplace_or
│ │ │ @@ -2491,15 +2491,15 @@
│ │ │      <12b8>   DW_AT_name        : (strp) (offset: 0x10ca): nb_true_divide
│ │ │      <12bc>   DW_AT_decl_file   : (data1) 17
│ │ │      <12bd>   DW_AT_decl_line   : (data1) 98
│ │ │      <12be>   DW_AT_decl_column : (data1) 16
│ │ │      <12bf>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <12c3>   DW_AT_data_member_location: (data1) 240
│ │ │   <2><12c4>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <12c5>   DW_AT_name        : (strp) (offset: 0x8d1): nb_inplace_floor_divide
│ │ │ +    <12c5>   DW_AT_name        : (strp) (offset: 0x8e5): nb_inplace_floor_divide
│ │ │      <12c9>   DW_AT_decl_file   : (data1) 17
│ │ │      <12ca>   DW_AT_decl_line   : (data1) 99
│ │ │      <12cb>   DW_AT_decl_column : (data1) 16
│ │ │      <12cc>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <12d0>   DW_AT_data_member_location: (data1) 248
│ │ │   <2><12d1>: Abbrev Number: 9 (DW_TAG_member)
│ │ │      <12d2>   DW_AT_name        : (strp) (offset: 0x17f6): nb_inplace_true_divide
│ │ │ @@ -2519,15 +2519,15 @@
│ │ │      <12ee>   DW_AT_name        : (strp) (offset: 0x3be): nb_matrix_multiply
│ │ │      <12f2>   DW_AT_decl_file   : (data1) 17
│ │ │      <12f3>   DW_AT_decl_line   : (data1) 104
│ │ │      <12f4>   DW_AT_decl_column : (data1) 16
│ │ │      <12f5>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <12f9>   DW_AT_data_member_location: (data2) 272
│ │ │   <2><12fb>: Abbrev Number: 9 (DW_TAG_member)
│ │ │ -    <12fc>   DW_AT_name        : (strp) (offset: 0xb00): nb_inplace_matrix_multiply
│ │ │ +    <12fc>   DW_AT_name        : (strp) (offset: 0xb14): nb_inplace_matrix_multiply
│ │ │      <1300>   DW_AT_decl_file   : (data1) 17
│ │ │      <1301>   DW_AT_decl_line   : (data1) 105
│ │ │      <1302>   DW_AT_decl_column : (data1) 16
│ │ │      <1303>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <1307>   DW_AT_data_member_location: (data2) 280
│ │ │   <2><1309>: Abbrev Number: 0
│ │ │   <1><130a>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ @@ -2560,22 +2560,22 @@
│ │ │      <133a>   DW_AT_name        : (strp) (offset: 0x18f4): sq_repeat
│ │ │      <133e>   DW_AT_decl_file   : (data1) 17
│ │ │      <133f>   DW_AT_decl_line   : (data1) 111
│ │ │      <1340>   DW_AT_decl_column : (data1) 18
│ │ │      <1341>   DW_AT_type        : (ref4) <0xe3e>, ssizeargfunc
│ │ │      <1345>   DW_AT_data_member_location: (data1) 16
│ │ │   <2><1346>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <1347>   DW_AT_name        : (strp) (offset: 0x6ec): sq_item
│ │ │ +    <1347>   DW_AT_name        : (strp) (offset: 0x700): sq_item
│ │ │      <134b>   DW_AT_decl_file   : (data1) 17
│ │ │      <134c>   DW_AT_decl_line   : (data1) 112
│ │ │      <134d>   DW_AT_decl_column : (data1) 18
│ │ │      <134e>   DW_AT_type        : (ref4) <0xe3e>, ssizeargfunc
│ │ │      <1352>   DW_AT_data_member_location: (data1) 24
│ │ │   <2><1353>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <1354>   DW_AT_name        : (strp) (offset: 0xb6f): was_sq_slice
│ │ │ +    <1354>   DW_AT_name        : (strp) (offset: 0xb83): was_sq_slice
│ │ │      <1358>   DW_AT_decl_file   : (data1) 17
│ │ │      <1359>   DW_AT_decl_line   : (data1) 113
│ │ │      <135a>   DW_AT_decl_column : (data1) 11
│ │ │      <135b>   DW_AT_type        : (ref4) <0x3a3>
│ │ │      <135f>   DW_AT_data_member_location: (data1) 32
│ │ │   <2><1360>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <1361>   DW_AT_name        : (strp) (offset: 0x13bd): sq_ass_item
│ │ │ @@ -2595,15 +2595,15 @@
│ │ │      <137b>   DW_AT_name        : (strp) (offset: 0x1389): sq_contains
│ │ │      <137f>   DW_AT_decl_file   : (data1) 17
│ │ │      <1380>   DW_AT_decl_line   : (data1) 116
│ │ │      <1381>   DW_AT_decl_column : (data1) 16
│ │ │      <1382>   DW_AT_type        : (ref4) <0xeba>, objobjproc
│ │ │      <1386>   DW_AT_data_member_location: (data1) 56
│ │ │   <2><1387>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <1388>   DW_AT_name        : (strp) (offset: 0xcdb): sq_inplace_concat
│ │ │ +    <1388>   DW_AT_name        : (strp) (offset: 0xcef): sq_inplace_concat
│ │ │      <138c>   DW_AT_decl_file   : (data1) 17
│ │ │      <138d>   DW_AT_decl_line   : (data1) 118
│ │ │      <138e>   DW_AT_decl_column : (data1) 16
│ │ │      <138f>   DW_AT_type        : (ref4) <0xdab>, binaryfunc
│ │ │      <1393>   DW_AT_data_member_location: (data1) 64
│ │ │   <2><1394>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <1395>   DW_AT_name        : (strp) (offset: 0x178d): sq_inplace_repeat
│ │ │ @@ -2679,15 +2679,15 @@
│ │ │   <1><141a>: Abbrev Number: 28 (DW_TAG_structure_type)
│ │ │      <141b>   DW_AT_byte_size   : (data1) 32
│ │ │      <141c>   DW_AT_decl_file   : (data1) 17
│ │ │      <141d>   DW_AT_decl_line   : (data1) 130
│ │ │      <141e>   DW_AT_decl_column : (data1) 9
│ │ │      <141f>   DW_AT_sibling     : (ref4) <0x1458>
│ │ │   <2><1423>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <1424>   DW_AT_name        : (strp) (offset: 0x8b0): am_await
│ │ │ +    <1424>   DW_AT_name        : (strp) (offset: 0x8c4): am_await
│ │ │      <1428>   DW_AT_decl_file   : (data1) 17
│ │ │      <1429>   DW_AT_decl_line   : (data1) 131
│ │ │      <142a>   DW_AT_decl_column : (data1) 15
│ │ │      <142b>   DW_AT_type        : (ref4) <0xd8a>, unaryfunc
│ │ │      <142f>   DW_AT_data_member_location: (data1) 0
│ │ │   <2><1430>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <1431>   DW_AT_name        : (strp) (offset: 0xdb5): am_aiter
│ │ │ @@ -2700,15 +2700,15 @@
│ │ │      <143e>   DW_AT_name        : (strp) (offset: 0x11a5): am_anext
│ │ │      <1442>   DW_AT_decl_file   : (data1) 17
│ │ │      <1443>   DW_AT_decl_line   : (data1) 133
│ │ │      <1444>   DW_AT_decl_column : (data1) 15
│ │ │      <1445>   DW_AT_type        : (ref4) <0xd8a>, unaryfunc
│ │ │      <1449>   DW_AT_data_member_location: (data1) 16
│ │ │   <2><144a>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <144b>   DW_AT_name        : (strp) (offset: 0x724): am_send
│ │ │ +    <144b>   DW_AT_name        : (strp) (offset: 0x738): am_send
│ │ │      <144f>   DW_AT_decl_file   : (data1) 17
│ │ │      <1450>   DW_AT_decl_line   : (data1) 134
│ │ │      <1451>   DW_AT_decl_column : (data1) 14
│ │ │      <1452>   DW_AT_type        : (ref4) <0x13eb>, sendfunc
│ │ │      <1456>   DW_AT_data_member_location: (data1) 24
│ │ │   <2><1457>: Abbrev Number: 0
│ │ │   <1><1458>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ @@ -2771,15 +2771,15 @@
│ │ │   <1><14bc>: Abbrev Number: 28 (DW_TAG_structure_type)
│ │ │      <14bd>   DW_AT_byte_size   : (data1) 40
│ │ │      <14be>   DW_AT_decl_file   : (data1) 3
│ │ │      <14bf>   DW_AT_decl_line   : (data1) 5
│ │ │      <14c0>   DW_AT_decl_column : (data1) 9
│ │ │      <14c1>   DW_AT_sibling     : (ref4) <0x14ed>
│ │ │   <2><14c5>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <14c6>   DW_AT_name        : (strp) (offset: 0x760): ob_base
│ │ │ +    <14c6>   DW_AT_name        : (strp) (offset: 0x774): ob_base
│ │ │      <14ca>   DW_AT_decl_file   : (data1) 3
│ │ │      <14cb>   DW_AT_decl_line   : (data1) 6
│ │ │      <14cc>   DW_AT_decl_column : (data1) 5
│ │ │      <14cd>   DW_AT_type        : (ref4) <0xd7e>, PyVarObject
│ │ │      <14d1>   DW_AT_data_member_location: (data1) 0
│ │ │   <2><14d2>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <14d3>   DW_AT_name        : (strp) (offset: 0x1784): ob_shash
│ │ │ @@ -2793,15 +2793,15 @@
│ │ │      <14e4>   DW_AT_decl_file   : (data1) 3
│ │ │      <14e5>   DW_AT_decl_line   : (data1) 8
│ │ │      <14e6>   DW_AT_decl_column : (data1) 10
│ │ │      <14e7>   DW_AT_type        : (ref4) <0x426>, char
│ │ │      <14eb>   DW_AT_data_member_location: (data1) 32
│ │ │   <2><14ec>: Abbrev Number: 0
│ │ │   <1><14ed>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ -    <14ee>   DW_AT_name        : (strp) (offset: 0x785): PyBytesObject
│ │ │ +    <14ee>   DW_AT_name        : (strp) (offset: 0x799): PyBytesObject
│ │ │      <14f2>   DW_AT_decl_file   : (data1) 3
│ │ │      <14f3>   DW_AT_decl_line   : (data1) 15
│ │ │      <14f4>   DW_AT_decl_column : (data1) 3
│ │ │      <14f5>   DW_AT_type        : (ref4) <0x14bc>
│ │ │   <1><14f9>: Abbrev Number: 35 (DW_TAG_array_type)
│ │ │      <14fa>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <14fe>   DW_AT_sibling     : (ref4) <0x1509>
│ │ │ @@ -2819,15 +2819,15 @@
│ │ │      <1516>   DW_AT_name        : (strp) (offset: 0x101a): PyModuleDef_Base
│ │ │      <151a>   DW_AT_byte_size   : (data1) 40
│ │ │      <151b>   DW_AT_decl_file   : (data1) 14
│ │ │      <151c>   DW_AT_decl_line   : (data1) 39
│ │ │      <151d>   DW_AT_decl_column : (data1) 16
│ │ │      <151e>   DW_AT_sibling     : (ref4) <0x1557>
│ │ │   <2><1522>: Abbrev Number: 2 (DW_TAG_member)
│ │ │ -    <1523>   DW_AT_name        : (strp) (offset: 0x760): ob_base
│ │ │ +    <1523>   DW_AT_name        : (strp) (offset: 0x774): ob_base
│ │ │      <1527>   DW_AT_decl_file   : (data1) 14
│ │ │      <1528>   DW_AT_decl_line   : (data1) 40
│ │ │      <1529>   DW_AT_decl_column : (data1) 3
│ │ │      <152a>   DW_AT_type        : (ref4) <0x69f>, PyObject, _object
│ │ │      <152e>   DW_AT_data_member_location: (data1) 0
│ │ │   <2><152f>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <1530>   DW_AT_name        : (strp) (offset: 0x10b6): m_init
│ │ │ @@ -2965,15 +2965,15 @@
│ │ │   <1><162d>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │      <162e>   DW_AT_name        : (strp) (offset: 0x6d4): _PyErr_StackItem
│ │ │      <1632>   DW_AT_decl_file   : (data1) 18
│ │ │      <1633>   DW_AT_decl_line   : (data1) 55
│ │ │      <1634>   DW_AT_decl_column : (data1) 3
│ │ │      <1635>   DW_AT_type        : (ref4) <0x1600>, _err_stackitem
│ │ │   <1><1639>: Abbrev Number: 25 (DW_TAG_structure_type)
│ │ │ -    <163a>   DW_AT_name        : (strp) (offset: 0x874): _stack_chunk
│ │ │ +    <163a>   DW_AT_name        : (strp) (offset: 0x888): _stack_chunk
│ │ │      <163e>   DW_AT_byte_size   : (data1) 32
│ │ │      <163f>   DW_AT_decl_file   : (data1) 18
│ │ │      <1640>   DW_AT_decl_line   : (data1) 57
│ │ │      <1641>   DW_AT_decl_column : (data1) 16
│ │ │      <1642>   DW_AT_sibling     : (ref4) <0x167b>
│ │ │   <2><1646>: Abbrev Number: 2 (DW_TAG_member)
│ │ │      <1647>   DW_AT_name        : (strp) (offset: 0x38d): previous
│ │ │ @@ -3016,15 +3016,15 @@
│ │ │   <1><168c>: Abbrev Number: 28 (DW_TAG_structure_type)
│ │ │      <168d>   DW_AT_byte_size   : (data1) 4
│ │ │      <168e>   DW_AT_decl_file   : (data1) 18
│ │ │      <168f>   DW_AT_decl_line   : (data1) 78
│ │ │      <1690>   DW_AT_decl_column : (data1) 5
│ │ │      <1691>   DW_AT_sibling     : (ref4) <0x16ee>
│ │ │   <2><1695>: Abbrev Number: 29 (DW_TAG_member)
│ │ │ -    <1696>   DW_AT_name        : (strp) (offset: 0xad8): initialized
│ │ │ +    <1696>   DW_AT_name        : (strp) (offset: 0xaec): initialized
│ │ │      <169a>   DW_AT_decl_file   : (implicit_const) 18
│ │ │      <169a>   DW_AT_decl_line   : (data1) 83
│ │ │      <169b>   DW_AT_decl_column : (implicit_const) 22
│ │ │      <169b>   DW_AT_type        : (ref4) <0x39c>, unsigned int
│ │ │      <169f>   DW_AT_bit_size    : (implicit_const) 1
│ │ │      <169f>   DW_AT_data_bit_offset: (data1) 0
│ │ │   <2><16a0>: Abbrev Number: 29 (DW_TAG_member)
│ │ │ @@ -3099,15 +3099,15 @@
│ │ │   <1><1702>: Abbrev Number: 5 (DW_TAG_pointer_type)
│ │ │      <1703>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <1703>   DW_AT_type        : (ref4) <0x162d>, _PyErr_StackItem, _err_stackitem
│ │ │   <1><1707>: Abbrev Number: 5 (DW_TAG_pointer_type)
│ │ │      <1708>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <1708>   DW_AT_type        : (ref4) <0x1680>, _PyStackChunk, _stack_chunk
│ │ │   <1><170c>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │ -    <170d>   DW_AT_name        : (strp) (offset: 0xb56): getter
│ │ │ +    <170d>   DW_AT_name        : (strp) (offset: 0xb6a): getter
│ │ │      <1711>   DW_AT_decl_file   : (data1) 16
│ │ │      <1712>   DW_AT_decl_line   : (data1) 8
│ │ │      <1713>   DW_AT_decl_column : (data1) 21
│ │ │      <1714>   DW_AT_type        : (ref4) <0x1572>
│ │ │   <1><1718>: Abbrev Number: 6 (DW_TAG_typedef)
│ │ │      <1719>   DW_AT_name        : (strp) (offset: 0x1085): setter
│ │ │      <171d>   DW_AT_decl_file   : (data1) 16
│ │ │ @@ -3127,17 +3127,17 @@
│ │ │      <1738>   DW_AT_type        : (ref4) <0xc9e>
│ │ │   <2><173c>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <173d>   DW_AT_type        : (ref4) <0x3a3>
│ │ │   <2><1741>: Abbrev Number: 0
│ │ │   <1><1742>: Abbrev Number: 18 (DW_TAG_base_type)
│ │ │      <1743>   DW_AT_byte_size   : (data1) 8
│ │ │      <1744>   DW_AT_encoding    : (data1) 7	(unsigned)
│ │ │ -    <1745>   DW_AT_name        : (strp) (offset: 0x7a1): long long unsigned int
│ │ │ +    <1745>   DW_AT_name        : (strp) (offset: 0x7b5): long long unsigned int
│ │ │   <1><1749>: Abbrev Number: 46 (DW_TAG_variable)
│ │ │ -    <174a>   DW_AT_name        : (strp) (offset: 0xced): numLogicalCores
│ │ │ +    <174a>   DW_AT_name        : (strp) (offset: 0xd01): numLogicalCores
│ │ │      <174e>   DW_AT_decl_file   : (implicit_const) 20
│ │ │      <174e>   DW_AT_decl_line   : (data1) 74
│ │ │      <174f>   DW_AT_decl_column : (data1) 36
│ │ │      <1750>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <1754>   DW_AT_const_value : (data1) 1
│ │ │   <1><1755>: Abbrev Number: 46 (DW_TAG_variable)
│ │ │      <1756>   DW_AT_name        : (strp) (offset: 0x1426): lastTimeCached
│ │ │ @@ -3176,36 +3176,36 @@
│ │ │      <1793>   DW_AT_byte_size   : (implicit_const) 4
│ │ │      <1793>   DW_AT_type        : (ref4) <0x39c>, unsigned int
│ │ │      <1797>   DW_AT_decl_file   : (data1) 21
│ │ │      <1798>   DW_AT_decl_line   : (data2) 349
│ │ │      <179a>   DW_AT_decl_column : (implicit_const) 14
│ │ │      <179a>   DW_AT_sibling     : (ref4) <0x189e>
│ │ │   <2><179e>: Abbrev Number: 15 (DW_TAG_enumerator)
│ │ │ -    <179f>   DW_AT_name        : (strp) (offset: 0x748): ZSTD_c_compressionLevel
│ │ │ +    <179f>   DW_AT_name        : (strp) (offset: 0x75c): ZSTD_c_compressionLevel
│ │ │      <17a3>   DW_AT_const_value : (data1) 100
│ │ │   <2><17a4>: Abbrev Number: 15 (DW_TAG_enumerator)
│ │ │      <17a5>   DW_AT_name        : (strp) (offset: 0x193c): ZSTD_c_windowLog
│ │ │      <17a9>   DW_AT_const_value : (data1) 101
│ │ │   <2><17aa>: Abbrev Number: 15 (DW_TAG_enumerator)
│ │ │      <17ab>   DW_AT_name        : (strp) (offset: 0x4d6): ZSTD_c_hashLog
│ │ │      <17af>   DW_AT_const_value : (data1) 102
│ │ │   <2><17b0>: Abbrev Number: 15 (DW_TAG_enumerator)
│ │ │      <17b1>   DW_AT_name        : (strp) (offset: 0x1774): ZSTD_c_chainLog
│ │ │      <17b5>   DW_AT_const_value : (data1) 103
│ │ │   <2><17b6>: Abbrev Number: 15 (DW_TAG_enumerator)
│ │ │      <17b7>   DW_AT_name        : (strp) (offset: 0x60d): ZSTD_c_searchLog
│ │ │      <17bb>   DW_AT_const_value : (data1) 104
│ │ │   <2><17bc>: Abbrev Number: 15 (DW_TAG_enumerator)
│ │ │ -    <17bd>   DW_AT_name        : (strp) (offset: 0x81e): ZSTD_c_minMatch
│ │ │ +    <17bd>   DW_AT_name        : (strp) (offset: 0x832): ZSTD_c_minMatch
│ │ │      <17c1>   DW_AT_const_value : (data1) 105
│ │ │   <2><17c2>: Abbrev Number: 15 (DW_TAG_enumerator)
│ │ │ -    <17c3>   DW_AT_name        : (strp) (offset: 0xd4f): ZSTD_c_targetLength
│ │ │ +    <17c3>   DW_AT_name        : (strp) (offset: 0x6e5): ZSTD_c_targetLength
│ │ │      <17c7>   DW_AT_const_value : (data1) 106
│ │ │   <2><17c8>: Abbrev Number: 15 (DW_TAG_enumerator)
│ │ │ -    <17c9>   DW_AT_name        : (strp) (offset: 0xb7c): ZSTD_c_strategy
│ │ │ +    <17c9>   DW_AT_name        : (strp) (offset: 0xb90): ZSTD_c_strategy
│ │ │      <17cd>   DW_AT_const_value : (data1) 107
│ │ │   <2><17ce>: Abbrev Number: 15 (DW_TAG_enumerator)
│ │ │      <17cf>   DW_AT_name        : (strp) (offset: 0x5d6): ZSTD_c_targetCBlockSize
│ │ │      <17d3>   DW_AT_const_value : (data1) 130
│ │ │   <2><17d4>: Abbrev Number: 15 (DW_TAG_enumerator)
│ │ │      <17d5>   DW_AT_name        : (strp) (offset: 0x447): ZSTD_c_enableLongDistanceMatching
│ │ │      <17d9>   DW_AT_const_value : (data1) 160
│ │ │ @@ -3260,45 +3260,45 @@
│ │ │   <2><1842>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │      <1843>   DW_AT_name        : (strp) (offset: 0x1885): ZSTD_c_experimentalParam8
│ │ │      <1847>   DW_AT_const_value : (data2) 1005
│ │ │   <2><1849>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │      <184a>   DW_AT_name        : (strp) (offset: 0x5a4): ZSTD_c_experimentalParam9
│ │ │      <184e>   DW_AT_const_value : (data2) 1006
│ │ │   <2><1850>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │ -    <1851>   DW_AT_name        : (strp) (offset: 0x9a6): ZSTD_c_experimentalParam10
│ │ │ +    <1851>   DW_AT_name        : (strp) (offset: 0x9ba): ZSTD_c_experimentalParam10
│ │ │      <1855>   DW_AT_const_value : (data2) 1007
│ │ │   <2><1857>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │ -    <1858>   DW_AT_name        : (strp) (offset: 0x9c1): ZSTD_c_experimentalParam11
│ │ │ +    <1858>   DW_AT_name        : (strp) (offset: 0x9d5): ZSTD_c_experimentalParam11
│ │ │      <185c>   DW_AT_const_value : (data2) 1008
│ │ │   <2><185e>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │ -    <185f>   DW_AT_name        : (strp) (offset: 0x9dc): ZSTD_c_experimentalParam12
│ │ │ +    <185f>   DW_AT_name        : (strp) (offset: 0x9f0): ZSTD_c_experimentalParam12
│ │ │      <1863>   DW_AT_const_value : (data2) 1009
│ │ │   <2><1865>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │ -    <1866>   DW_AT_name        : (strp) (offset: 0x9f7): ZSTD_c_experimentalParam13
│ │ │ +    <1866>   DW_AT_name        : (strp) (offset: 0xa0b): ZSTD_c_experimentalParam13
│ │ │      <186a>   DW_AT_const_value : (data2) 1010
│ │ │   <2><186c>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │ -    <186d>   DW_AT_name        : (strp) (offset: 0xa12): ZSTD_c_experimentalParam14
│ │ │ +    <186d>   DW_AT_name        : (strp) (offset: 0xa26): ZSTD_c_experimentalParam14
│ │ │      <1871>   DW_AT_const_value : (data2) 1011
│ │ │   <2><1873>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │ -    <1874>   DW_AT_name        : (strp) (offset: 0xa2d): ZSTD_c_experimentalParam15
│ │ │ +    <1874>   DW_AT_name        : (strp) (offset: 0xa41): ZSTD_c_experimentalParam15
│ │ │      <1878>   DW_AT_const_value : (data2) 1012
│ │ │   <2><187a>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │ -    <187b>   DW_AT_name        : (strp) (offset: 0xa48): ZSTD_c_experimentalParam16
│ │ │ +    <187b>   DW_AT_name        : (strp) (offset: 0xa5c): ZSTD_c_experimentalParam16
│ │ │      <187f>   DW_AT_const_value : (data2) 1013
│ │ │   <2><1881>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │ -    <1882>   DW_AT_name        : (strp) (offset: 0xa63): ZSTD_c_experimentalParam17
│ │ │ +    <1882>   DW_AT_name        : (strp) (offset: 0xa77): ZSTD_c_experimentalParam17
│ │ │      <1886>   DW_AT_const_value : (data2) 1014
│ │ │   <2><1888>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │ -    <1889>   DW_AT_name        : (strp) (offset: 0xa7e): ZSTD_c_experimentalParam18
│ │ │ +    <1889>   DW_AT_name        : (strp) (offset: 0xa92): ZSTD_c_experimentalParam18
│ │ │      <188d>   DW_AT_const_value : (data2) 1015
│ │ │   <2><188f>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │ -    <1890>   DW_AT_name        : (strp) (offset: 0xa99): ZSTD_c_experimentalParam19
│ │ │ +    <1890>   DW_AT_name        : (strp) (offset: 0xaad): ZSTD_c_experimentalParam19
│ │ │      <1894>   DW_AT_const_value : (data2) 1016
│ │ │   <2><1896>: Abbrev Number: 13 (DW_TAG_enumerator)
│ │ │ -    <1897>   DW_AT_name        : (strp) (offset: 0xc12): ZSTD_c_experimentalParam20
│ │ │ +    <1897>   DW_AT_name        : (strp) (offset: 0xc26): ZSTD_c_experimentalParam20
│ │ │      <189b>   DW_AT_const_value : (data2) 1017
│ │ │   <2><189d>: Abbrev Number: 0
│ │ │   <1><189e>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │      <189f>   DW_AT_name        : (strp) (offset: 0x1622): ZSTD_cParameter
│ │ │      <18a3>   DW_AT_decl_file   : (data1) 21
│ │ │      <18a4>   DW_AT_decl_line   : (data2) 542
│ │ │      <18a6>   DW_AT_decl_column : (data1) 3
│ │ │ @@ -3329,21 +3329,21 @@
│ │ │      <18d9>   DW_AT_decl_file   : (implicit_const) 21
│ │ │      <18d9>   DW_AT_decl_line   : (data2) 704
│ │ │      <18db>   DW_AT_decl_column : (data1) 10
│ │ │      <18dc>   DW_AT_type        : (ref4) <0x36e>, size_t, long unsigned int
│ │ │      <18e0>   DW_AT_data_member_location: (data1) 16
│ │ │   <2><18e1>: Abbrev Number: 0
│ │ │   <1><18e2>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │ -    <18e3>   DW_AT_name        : (strp) (offset: 0xc8f): ZSTD_inBuffer
│ │ │ +    <18e3>   DW_AT_name        : (strp) (offset: 0xca3): ZSTD_inBuffer
│ │ │      <18e7>   DW_AT_decl_file   : (data1) 21
│ │ │      <18e8>   DW_AT_decl_line   : (data2) 705
│ │ │      <18ea>   DW_AT_decl_column : (data1) 3
│ │ │      <18eb>   DW_AT_type        : (ref4) <0x18ab>, ZSTD_inBuffer_s
│ │ │   <1><18ef>: Abbrev Number: 47 (DW_TAG_structure_type)
│ │ │ -    <18f0>   DW_AT_name        : (strp) (offset: 0x949): ZSTD_outBuffer_s
│ │ │ +    <18f0>   DW_AT_name        : (strp) (offset: 0x95d): ZSTD_outBuffer_s
│ │ │      <18f4>   DW_AT_byte_size   : (data1) 24
│ │ │      <18f5>   DW_AT_decl_file   : (data1) 21
│ │ │      <18f6>   DW_AT_decl_line   : (data2) 707
│ │ │      <18f8>   DW_AT_decl_column : (data1) 16
│ │ │      <18f9>   DW_AT_sibling     : (ref4) <0x1926>
│ │ │   <2><18fd>: Abbrev Number: 40 (DW_TAG_member)
│ │ │      <18fe>   DW_AT_name        : (string) dst
│ │ │ @@ -3364,15 +3364,15 @@
│ │ │      <191d>   DW_AT_decl_file   : (implicit_const) 21
│ │ │      <191d>   DW_AT_decl_line   : (data2) 710
│ │ │      <191f>   DW_AT_decl_column : (data1) 10
│ │ │      <1920>   DW_AT_type        : (ref4) <0x36e>, size_t, long unsigned int
│ │ │      <1924>   DW_AT_data_member_location: (data1) 16
│ │ │   <2><1925>: Abbrev Number: 0
│ │ │   <1><1926>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │ -    <1927>   DW_AT_name        : (strp) (offset: 0x80f): ZSTD_outBuffer
│ │ │ +    <1927>   DW_AT_name        : (strp) (offset: 0x823): ZSTD_outBuffer
│ │ │      <192b>   DW_AT_decl_file   : (data1) 21
│ │ │      <192c>   DW_AT_decl_line   : (data2) 711
│ │ │      <192e>   DW_AT_decl_column : (data1) 3
│ │ │      <192f>   DW_AT_type        : (ref4) <0x18ef>, ZSTD_outBuffer_s
│ │ │   <1><1933>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │      <1934>   DW_AT_name        : (strp) (offset: 0xed9): ZSTD_DStream
│ │ │      <1938>   DW_AT_decl_file   : (data1) 21
│ │ │ @@ -3400,15 +3400,15 @@
│ │ │      <1972>   DW_AT_type        : (ref4) <0x59b>, PyMethodDef, PyMethodDef
│ │ │      <1976>   DW_AT_sibling     : (ref4) <0x1981>
│ │ │   <2><197a>: Abbrev Number: 38 (DW_TAG_subrange_type)
│ │ │      <197b>   DW_AT_type        : (ref4) <0x37a>, long unsigned int
│ │ │      <197f>   DW_AT_upper_bound : (data1) 35
│ │ │   <2><1980>: Abbrev Number: 0
│ │ │   <1><1981>: Abbrev Number: 32 (DW_TAG_variable)
│ │ │ -    <1982>   DW_AT_name        : (strp) (offset: 0xc83): ZstdMethods
│ │ │ +    <1982>   DW_AT_name        : (strp) (offset: 0xc97): ZstdMethods
│ │ │      <1986>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <1986>   DW_AT_decl_line   : (data2) 678
│ │ │      <1988>   DW_AT_decl_column : (data1) 20
│ │ │      <1989>   DW_AT_type        : (ref4) <0x1971>, PyMethodDef, PyMethodDef
│ │ │      <198d>   DW_AT_location    : (exprloc) 9 byte block: 3 e0 70 0 0 0 0 0 0 	(DW_OP_addr: 70e0)
│ │ │   <1><1997>: Abbrev Number: 47 (DW_TAG_structure_type)
│ │ │      <1998>   DW_AT_name        : (strp) (offset: 0xf39): module_state
│ │ │ @@ -3524,15 +3524,15 @@
│ │ │      <1a75>   DW_AT_decl_line   : (data2) 911
│ │ │      <1a77>   DW_AT_decl_column : (data1) 27
│ │ │      <1a78>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1a78>   DW_AT_type        : (ref4) <0x1a2b>
│ │ │      <1a7c>   DW_AT_declaration : (flag_present) 1
│ │ │   <1><1a7c>: Abbrev Number: 17 (DW_TAG_subprogram)
│ │ │      <1a7d>   DW_AT_external    : (flag_present) 1
│ │ │ -    <1a7d>   DW_AT_name        : (strp) (offset: 0xc3b): ZSTD_findFrameCompressedSize
│ │ │ +    <1a7d>   DW_AT_name        : (strp) (offset: 0xc4f): ZSTD_findFrameCompressedSize
│ │ │      <1a81>   DW_AT_decl_file   : (data1) 21
│ │ │      <1a82>   DW_AT_decl_line   : (data1) 227
│ │ │      <1a83>   DW_AT_decl_column : (data1) 20
│ │ │      <1a84>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1a84>   DW_AT_type        : (ref4) <0x36e>, size_t, long unsigned int
│ │ │      <1a88>   DW_AT_declaration : (flag_present) 1
│ │ │      <1a88>   DW_AT_sibling     : (ref4) <0x1a97>
│ │ │ @@ -3637,15 +3637,15 @@
│ │ │   <2><1b35>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <1b36>   DW_AT_type        : (ref4) <0x396>
│ │ │   <2><1b3a>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <1b3b>   DW_AT_type        : (ref4) <0x36e>, size_t, long unsigned int
│ │ │   <2><1b3f>: Abbrev Number: 0
│ │ │   <1><1b40>: Abbrev Number: 41 (DW_TAG_subprogram)
│ │ │      <1b41>   DW_AT_external    : (flag_present) 1
│ │ │ -    <1b41>   DW_AT_name        : (strp) (offset: 0xb44): PyEval_SaveThread
│ │ │ +    <1b41>   DW_AT_name        : (strp) (offset: 0xb58): PyEval_SaveThread
│ │ │      <1b45>   DW_AT_decl_file   : (data1) 24
│ │ │      <1b46>   DW_AT_decl_line   : (data1) 111
│ │ │      <1b47>   DW_AT_decl_column : (data1) 29
│ │ │      <1b48>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1b48>   DW_AT_type        : (ref4) <0x16ee>
│ │ │      <1b4c>   DW_AT_declaration : (flag_present) 1
│ │ │   <1><1b4c>: Abbrev Number: 17 (DW_TAG_subprogram)
│ │ │ @@ -3690,15 +3690,15 @@
│ │ │      <1b8e>   DW_AT_type        : (ref4) <0xc9e>
│ │ │   <2><1b92>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <1b93>   DW_AT_type        : (ref4) <0x10f6>
│ │ │   <2><1b97>: Abbrev Number: 42 (DW_TAG_unspecified_parameters)
│ │ │   <2><1b98>: Abbrev Number: 0
│ │ │   <1><1b99>: Abbrev Number: 17 (DW_TAG_subprogram)
│ │ │      <1b9a>   DW_AT_external    : (flag_present) 1
│ │ │ -    <1b9a>   DW_AT_name        : (strp) (offset: 0x1b8): printd2e
│ │ │ +    <1b9a>   DW_AT_name        : (strp) (offset: 0x1d): printd2e
│ │ │      <1b9e>   DW_AT_decl_file   : (data1) 23
│ │ │      <1b9f>   DW_AT_decl_line   : (data1) 31
│ │ │      <1ba0>   DW_AT_decl_column : (data1) 5
│ │ │      <1ba1>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1ba1>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <1ba5>   DW_AT_declaration : (flag_present) 1
│ │ │      <1ba5>   DW_AT_sibling     : (ref4) <0x1bb9>
│ │ │ @@ -3745,33 +3745,33 @@
│ │ │      <1bf1>   DW_AT_decl_line   : (data1) 128
│ │ │      <1bf2>   DW_AT_decl_column : (data1) 25
│ │ │      <1bf3>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1bf3>   DW_AT_type        : (ref4) <0x10f6>
│ │ │      <1bf7>   DW_AT_declaration : (flag_present) 1
│ │ │   <1><1bf7>: Abbrev Number: 36 (DW_TAG_subprogram)
│ │ │      <1bf8>   DW_AT_external    : (flag_present) 1
│ │ │ -    <1bf8>   DW_AT_name        : (strp) (offset: 0x7cd): ZSTD_maxCLevel
│ │ │ +    <1bf8>   DW_AT_name        : (strp) (offset: 0x7e1): ZSTD_maxCLevel
│ │ │      <1bfc>   DW_AT_decl_file   : (implicit_const) 21
│ │ │      <1bfc>   DW_AT_decl_line   : (data2) 263
│ │ │      <1bfe>   DW_AT_decl_column : (data1) 26
│ │ │      <1bff>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1bff>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <1c03>   DW_AT_declaration : (flag_present) 1
│ │ │   <1><1c03>: Abbrev Number: 36 (DW_TAG_subprogram)
│ │ │      <1c04>   DW_AT_external    : (flag_present) 1
│ │ │ -    <1c04>   DW_AT_name        : (strp) (offset: 0xbbe): ZSTD_defaultCLevel
│ │ │ +    <1c04>   DW_AT_name        : (strp) (offset: 0xbd2): ZSTD_defaultCLevel
│ │ │      <1c08>   DW_AT_decl_file   : (implicit_const) 21
│ │ │      <1c08>   DW_AT_decl_line   : (data2) 264
│ │ │      <1c0a>   DW_AT_decl_column : (data1) 26
│ │ │      <1c0b>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1c0b>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <1c0f>   DW_AT_declaration : (flag_present) 1
│ │ │   <1><1c0f>: Abbrev Number: 17 (DW_TAG_subprogram)
│ │ │      <1c10>   DW_AT_external    : (flag_present) 1
│ │ │ -    <1c10>   DW_AT_name        : (strp) (offset: 0x7dc): UTIL_setCpuCoresCacheTTL
│ │ │ +    <1c10>   DW_AT_name        : (strp) (offset: 0x7f0): UTIL_setCpuCoresCacheTTL
│ │ │      <1c14>   DW_AT_decl_file   : (data1) 20
│ │ │      <1c15>   DW_AT_decl_line   : (data1) 79
│ │ │      <1c16>   DW_AT_decl_column : (data1) 5
│ │ │      <1c17>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1c17>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <1c1b>   DW_AT_declaration : (flag_present) 1
│ │ │      <1c1b>   DW_AT_sibling     : (ref4) <0x1c25>
│ │ │ @@ -3815,24 +3815,24 @@
│ │ │      <1c5e>   DW_AT_decl_line   : (data1) 80
│ │ │      <1c5f>   DW_AT_decl_column : (data1) 5
│ │ │      <1c60>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1c60>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <1c64>   DW_AT_declaration : (flag_present) 1
│ │ │   <1><1c64>: Abbrev Number: 41 (DW_TAG_subprogram)
│ │ │      <1c65>   DW_AT_external    : (flag_present) 1
│ │ │ -    <1c65>   DW_AT_name        : (strp) (offset: 0xcae): UTIL_countAvailableCores
│ │ │ +    <1c65>   DW_AT_name        : (strp) (offset: 0xcc2): UTIL_countAvailableCores
│ │ │      <1c69>   DW_AT_decl_file   : (data1) 20
│ │ │      <1c6a>   DW_AT_decl_line   : (data1) 78
│ │ │      <1c6b>   DW_AT_decl_column : (data1) 5
│ │ │      <1c6c>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1c6c>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <1c70>   DW_AT_declaration : (flag_present) 1
│ │ │   <1><1c70>: Abbrev Number: 17 (DW_TAG_subprogram)
│ │ │      <1c71>   DW_AT_external    : (flag_present) 1
│ │ │ -    <1c71>   DW_AT_name        : (strp) (offset: 0xb1b): PyModule_AddObject
│ │ │ +    <1c71>   DW_AT_name        : (strp) (offset: 0xb2f): PyModule_AddObject
│ │ │      <1c75>   DW_AT_decl_file   : (data1) 28
│ │ │      <1c76>   DW_AT_decl_line   : (data1) 37
│ │ │      <1c77>   DW_AT_decl_column : (data1) 17
│ │ │      <1c78>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1c78>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <1c7c>   DW_AT_declaration : (flag_present) 1
│ │ │      <1c7c>   DW_AT_sibling     : (ref4) <0x1c90>
│ │ │ @@ -3858,15 +3858,15 @@
│ │ │   <2><1ca5>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <1ca6>   DW_AT_type        : (ref4) <0xc9e>
│ │ │   <2><1caa>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │      <1cab>   DW_AT_type        : (ref4) <0xc9e>
│ │ │   <2><1caf>: Abbrev Number: 0
│ │ │   <1><1cb0>: Abbrev Number: 56 (DW_TAG_subprogram)
│ │ │      <1cb1>   DW_AT_external    : (flag_present) 1
│ │ │ -    <1cb1>   DW_AT_name        : (strp) (offset: 0xb97): _Py_Dealloc
│ │ │ +    <1cb1>   DW_AT_name        : (strp) (offset: 0xbab): _Py_Dealloc
│ │ │      <1cb5>   DW_AT_decl_file   : (data1) 2
│ │ │      <1cb6>   DW_AT_decl_line   : (data1) 237
│ │ │      <1cb7>   DW_AT_decl_column : (implicit_const) 18
│ │ │      <1cb7>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1cb7>   DW_AT_declaration : (flag_present) 1
│ │ │      <1cb7>   DW_AT_sibling     : (ref4) <0x1cc1>
│ │ │   <2><1cbb>: Abbrev Number: 3 (DW_TAG_formal_parameter)
│ │ │ @@ -3914,15 +3914,15 @@
│ │ │      <1d03>   DW_AT_type        : (ref4) <0x1d08>
│ │ │   <2><1d07>: Abbrev Number: 0
│ │ │   <1><1d08>: Abbrev Number: 5 (DW_TAG_pointer_type)
│ │ │      <1d09>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <1d09>   DW_AT_type        : (ref4) <0x4d8>, PyModuleDef, PyModuleDef
│ │ │   <1><1d0d>: Abbrev Number: 30 (DW_TAG_subprogram)
│ │ │      <1d0e>   DW_AT_external    : (flag_present) 1
│ │ │ -    <1d0e>   DW_AT_name        : (strp) (offset: 0xc2d): ZSTD_freeCCtx
│ │ │ +    <1d0e>   DW_AT_name        : (strp) (offset: 0xc41): ZSTD_freeCCtx
│ │ │      <1d12>   DW_AT_decl_file   : (implicit_const) 21
│ │ │      <1d12>   DW_AT_decl_line   : (data2) 282
│ │ │      <1d14>   DW_AT_decl_column : (data1) 24
│ │ │      <1d15>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1d15>   DW_AT_type        : (ref4) <0x36e>, size_t, long unsigned int
│ │ │      <1d19>   DW_AT_declaration : (flag_present) 1
│ │ │      <1d19>   DW_AT_sibling     : (ref4) <0x1d23>
│ │ │ @@ -4068,15 +4068,15 @@
│ │ │      <1e8c>   DW_AT_call_value  : (exprloc) 9 byte block: 3 2e 41 0 0 0 0 0 0 	(DW_OP_addr: 412e)
│ │ │   <3><1e96>: Abbrev Number: 1 (DW_TAG_call_site_parameter)
│ │ │      <1e97>   DW_AT_location    : (exprloc) 1 byte block: 54 	(DW_OP_reg4 (rsi))
│ │ │      <1e99>   DW_AT_call_value  : (exprloc) 1 byte block: 30 	(DW_OP_lit0)
│ │ │   <3><1e9b>: Abbrev Number: 0
│ │ │   <2><1e9c>: Abbrev Number: 0
│ │ │   <1><1e9d>: Abbrev Number: 21 (DW_TAG_subprogram)
│ │ │ -    <1e9e>   DW_AT_name        : (strp) (offset: 0xbd1): myextension_clear
│ │ │ +    <1e9e>   DW_AT_name        : (strp) (offset: 0xbe5): myextension_clear
│ │ │      <1ea2>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <1ea2>   DW_AT_decl_line   : (data2) 757
│ │ │      <1ea4>   DW_AT_decl_column : (data1) 12
│ │ │      <1ea5>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <1ea5>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <1ea9>   DW_AT_low_pc      : (addr) 0x2510
│ │ │      <1eb1>   DW_AT_high_pc     : (data8) 0x47
│ │ │ @@ -4199,15 +4199,15 @@
│ │ │      <1ff2>   DW_AT_location    : (sec_offset) 0xd2 (location list)
│ │ │      <1ff6>   DW_AT_GNU_locviews: (sec_offset) 0xcc
│ │ │   <2><1ffa>: Abbrev Number: 49 (DW_TAG_lexical_block)
│ │ │      <1ffb>   DW_AT_low_pc      : (addr) 0x24d4
│ │ │      <2003>   DW_AT_high_pc     : (data8) 0x11
│ │ │      <200b>   DW_AT_sibling     : (ref4) <0x2050>
│ │ │   <3><200f>: Abbrev Number: 14 (DW_TAG_variable)
│ │ │ -    <2010>   DW_AT_name        : (strp) (offset: 0x8e9): vret
│ │ │ +    <2010>   DW_AT_name        : (strp) (offset: 0x8fd): vret
│ │ │      <2014>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <2014>   DW_AT_decl_line   : (data2) 752
│ │ │      <2016>   DW_AT_decl_column : (data1) 5
│ │ │      <2017>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <201b>   DW_AT_location    : (sec_offset) 0xe7 (location list)
│ │ │      <201f>   DW_AT_GNU_locviews: (sec_offset) 0xe5
│ │ │   <3><2023>: Abbrev Number: 4 (DW_TAG_call_site)
│ │ │ @@ -4251,15 +4251,15 @@
│ │ │      <208f>   DW_AT_decl_line   : (data2) 725
│ │ │      <2091>   DW_AT_decl_column : (data1) 12
│ │ │      <2092>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <2092>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <2096>   DW_AT_inline      : (implicit_const) 1	(inlined)
│ │ │      <2096>   DW_AT_sibling     : (ref4) <0x20b5>
│ │ │   <2><209a>: Abbrev Number: 16 (DW_TAG_formal_parameter)
│ │ │ -    <209b>   DW_AT_name        : (strp) (offset: 0xca7): module
│ │ │ +    <209b>   DW_AT_name        : (strp) (offset: 0xcbb): module
│ │ │      <209f>   DW_AT_decl_file   : (data1) 1
│ │ │      <20a0>   DW_AT_decl_line   : (data2) 725
│ │ │      <20a2>   DW_AT_decl_column : (data1) 35
│ │ │      <20a3>   DW_AT_type        : (ref4) <0xc9e>
│ │ │   <2><20a7>: Abbrev Number: 33 (DW_TAG_variable)
│ │ │      <20a8>   DW_AT_name        : (strp) (offset: 0x153e): threads
│ │ │      <20ac>   DW_AT_decl_file   : (data1) 1
│ │ │ @@ -4424,15 +4424,15 @@
│ │ │      <2261>   DW_AT_call_value  : (exprloc) 9 byte block: 3 3e 40 0 0 0 0 0 0 	(DW_OP_addr: 403e)
│ │ │   <3><226b>: Abbrev Number: 1 (DW_TAG_call_site_parameter)
│ │ │      <226c>   DW_AT_location    : (exprloc) 1 byte block: 54 	(DW_OP_reg4 (rsi))
│ │ │      <226e>   DW_AT_call_value  : (exprloc) 3 byte block: a 0 1 	(DW_OP_const2u: 256)
│ │ │   <3><2272>: Abbrev Number: 0
│ │ │   <2><2273>: Abbrev Number: 0
│ │ │   <1><2274>: Abbrev Number: 21 (DW_TAG_subprogram)
│ │ │ -    <2275>   DW_AT_name        : (strp) (offset: 0x768): py_zstd_stop_cpu_cores_cache
│ │ │ +    <2275>   DW_AT_name        : (strp) (offset: 0x77c): py_zstd_stop_cpu_cores_cache
│ │ │      <2279>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <2279>   DW_AT_decl_line   : (data2) 623
│ │ │      <227b>   DW_AT_decl_column : (data1) 18
│ │ │      <227c>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <227c>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <2280>   DW_AT_low_pc      : (addr) 0x2560
│ │ │      <2288>   DW_AT_high_pc     : (data8) 0x1a
│ │ │ @@ -4495,15 +4495,15 @@
│ │ │      <2327>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <2327>   DW_AT_decl_line   : (data2) 603
│ │ │      <2329>   DW_AT_decl_column : (data1) 76
│ │ │      <232a>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <232e>   DW_AT_location    : (sec_offset) 0x1e5 (location list)
│ │ │      <2332>   DW_AT_GNU_locviews: (sec_offset) 0x1df
│ │ │   <2><2336>: Abbrev Number: 32 (DW_TAG_variable)
│ │ │ -    <2337>   DW_AT_name        : (strp) (offset: 0xc67): cacheTTL
│ │ │ +    <2337>   DW_AT_name        : (strp) (offset: 0xc7b): cacheTTL
│ │ │      <233b>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <233b>   DW_AT_decl_line   : (data2) 608
│ │ │      <233d>   DW_AT_decl_column : (data1) 13
│ │ │      <233e>   DW_AT_type        : (ref4) <0x436>, int32_t, __int32_t, int
│ │ │      <2342>   DW_AT_location    : (exprloc) 2 byte block: 91 64 	(DW_OP_fbreg: -28)
│ │ │   <2><2345>: Abbrev Number: 4 (DW_TAG_call_site)
│ │ │      <2346>   DW_AT_call_return_pc: (addr) 0x2663
│ │ │ @@ -4582,15 +4582,15 @@
│ │ │      <2424>   DW_AT_call_origin : (ref4) <0x1c41>
│ │ │   <3><2428>: Abbrev Number: 1 (DW_TAG_call_site_parameter)
│ │ │      <2429>   DW_AT_location    : (exprloc) 1 byte block: 55 	(DW_OP_reg5 (rdi))
│ │ │      <242b>   DW_AT_call_value  : (exprloc) 9 byte block: 3 3e 40 0 0 0 0 0 0 	(DW_OP_addr: 403e)
│ │ │   <3><2435>: Abbrev Number: 0
│ │ │   <2><2436>: Abbrev Number: 0
│ │ │   <1><2437>: Abbrev Number: 34 (DW_TAG_subprogram)
│ │ │ -    <2438>   DW_AT_name        : (strp) (offset: 0x95a): py_zstd_is_debug_error_enabled
│ │ │ +    <2438>   DW_AT_name        : (strp) (offset: 0x96e): py_zstd_is_debug_error_enabled
│ │ │      <243c>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <243c>   DW_AT_decl_line   : (data2) 584
│ │ │      <243e>   DW_AT_decl_column : (implicit_const) 18
│ │ │      <243e>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <243e>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <2442>   DW_AT_sibling     : (ref4) <0x2461>
│ │ │   <2><2446>: Abbrev Number: 16 (DW_TAG_formal_parameter)
│ │ │ @@ -4709,15 +4709,15 @@
│ │ │      <2527>   DW_AT_name        : (strp) (offset: 0x110a): args
│ │ │      <252b>   DW_AT_decl_file   : (data1) 1
│ │ │      <252c>   DW_AT_decl_line   : (data2) 528
│ │ │      <252e>   DW_AT_decl_column : (data1) 65
│ │ │      <252f>   DW_AT_type        : (ref4) <0xc9e>
│ │ │   <2><2533>: Abbrev Number: 0
│ │ │   <1><2534>: Abbrev Number: 43 (DW_TAG_subprogram)
│ │ │ -    <2535>   DW_AT_name        : (strp) (offset: 0xab4): py_zstd_library_external
│ │ │ +    <2535>   DW_AT_name        : (strp) (offset: 0xac8): py_zstd_library_external
│ │ │      <2539>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <2539>   DW_AT_decl_line   : (data2) 516
│ │ │      <253b>   DW_AT_decl_column : (data1) 18
│ │ │      <253c>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <253c>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <2540>   DW_AT_inline      : (implicit_const) 1	(inlined)
│ │ │      <2540>   DW_AT_sibling     : (ref4) <0x255f>
│ │ │ @@ -4832,15 +4832,15 @@
│ │ │      <2656>   DW_AT_call_origin : (ref4) <0x1bd4>
│ │ │   <3><265a>: Abbrev Number: 1 (DW_TAG_call_site_parameter)
│ │ │      <265b>   DW_AT_location    : (exprloc) 1 byte block: 55 	(DW_OP_reg5 (rdi))
│ │ │      <265d>   DW_AT_call_value  : (exprloc) 9 byte block: 3 5 41 0 0 0 0 0 0 	(DW_OP_addr: 4105)
│ │ │   <3><2667>: Abbrev Number: 0
│ │ │   <2><2668>: Abbrev Number: 0
│ │ │   <1><2669>: Abbrev Number: 21 (DW_TAG_subprogram)
│ │ │ -    <266a>   DW_AT_name        : (strp) (offset: 0xd25): py_zstd_library_version_compiled
│ │ │ +    <266a>   DW_AT_name        : (strp) (offset: 0xd39): py_zstd_library_version_compiled
│ │ │      <266e>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <266e>   DW_AT_decl_line   : (data2) 464
│ │ │      <2670>   DW_AT_decl_column : (data1) 18
│ │ │      <2671>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <2671>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <2675>   DW_AT_low_pc      : (addr) 0x2720
│ │ │      <267d>   DW_AT_high_pc     : (data8) 0x15
│ │ │ @@ -4980,15 +4980,15 @@
│ │ │      <27dc>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <27dc>   DW_AT_decl_line   : (data2) 298
│ │ │      <27de>   DW_AT_decl_column : (data1) 63
│ │ │      <27df>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <27e3>   DW_AT_location    : (sec_offset) 0x309 (location list)
│ │ │      <27e7>   DW_AT_GNU_locviews: (sec_offset) 0x303
│ │ │   <2><27eb>: Abbrev Number: 14 (DW_TAG_variable)
│ │ │ -    <27ec>   DW_AT_name        : (strp) (offset: 0x7f5): result
│ │ │ +    <27ec>   DW_AT_name        : (strp) (offset: 0x809): result
│ │ │      <27f0>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <27f0>   DW_AT_decl_line   : (data2) 302
│ │ │      <27f2>   DW_AT_decl_column : (data1) 18
│ │ │      <27f3>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <27f7>   DW_AT_location    : (sec_offset) 0x338 (location list)
│ │ │      <27fb>   DW_AT_GNU_locviews: (sec_offset) 0x322
│ │ │   <2><27ff>: Abbrev Number: 32 (DW_TAG_variable)
│ │ │ @@ -5034,15 +5034,15 @@
│ │ │      <285f>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <285f>   DW_AT_decl_line   : (data2) 305
│ │ │      <2861>   DW_AT_decl_column : (data1) 17
│ │ │      <2862>   DW_AT_type        : (ref4) <0x466>, uint64_t, __uint64_t, long unsigned int
│ │ │      <2866>   DW_AT_location    : (sec_offset) 0x41c (location list)
│ │ │      <286a>   DW_AT_GNU_locviews: (sec_offset) 0x404
│ │ │   <2><286e>: Abbrev Number: 14 (DW_TAG_variable)
│ │ │ -    <286f>   DW_AT_name        : (strp) (offset: 0xacd): frame_size
│ │ │ +    <286f>   DW_AT_name        : (strp) (offset: 0xae1): frame_size
│ │ │      <2873>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <2873>   DW_AT_decl_line   : (data2) 305
│ │ │      <2875>   DW_AT_decl_column : (data1) 28
│ │ │      <2876>   DW_AT_type        : (ref4) <0x466>, uint64_t, __uint64_t, long unsigned int
│ │ │      <287a>   DW_AT_location    : (sec_offset) 0x476 (location list)
│ │ │      <287e>   DW_AT_GNU_locviews: (sec_offset) 0x472
│ │ │   <2><2882>: Abbrev Number: 33 (DW_TAG_variable)
│ │ │ @@ -5064,15 +5064,15 @@
│ │ │      <28a8>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <28a8>   DW_AT_decl_line   : (data2) 307
│ │ │      <28aa>   DW_AT_decl_column : (data1) 17
│ │ │      <28ab>   DW_AT_type        : (ref4) <0x36e>, size_t, long unsigned int
│ │ │      <28af>   DW_AT_location    : (sec_offset) 0x4aa (location list)
│ │ │      <28b3>   DW_AT_GNU_locviews: (sec_offset) 0x4a4
│ │ │   <2><28b7>: Abbrev Number: 14 (DW_TAG_variable)
│ │ │ -    <28b8>   DW_AT_name        : (strp) (offset: 0x979): processed
│ │ │ +    <28b8>   DW_AT_name        : (strp) (offset: 0x98d): processed
│ │ │      <28bc>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <28bc>   DW_AT_decl_line   : (data2) 307
│ │ │      <28be>   DW_AT_decl_column : (data1) 28
│ │ │      <28bf>   DW_AT_type        : (ref4) <0x36e>, size_t, long unsigned int
│ │ │      <28c3>   DW_AT_location    : (sec_offset) 0x4c2 (location list)
│ │ │      <28c7>   DW_AT_GNU_locviews: (sec_offset) 0x4c0
│ │ │   <2><28cb>: Abbrev Number: 27 (DW_TAG_lexical_block)
│ │ │ @@ -5185,15 +5185,15 @@
│ │ │      <29fa>   DW_AT_call_origin : (ref4) <0x1b40>
│ │ │   <4><29fe>: Abbrev Number: 0
│ │ │   <3><29ff>: Abbrev Number: 49 (DW_TAG_lexical_block)
│ │ │      <2a00>   DW_AT_low_pc      : (addr) 0x2d80
│ │ │      <2a08>   DW_AT_high_pc     : (data8) 0x20
│ │ │      <2a10>   DW_AT_sibling     : (ref4) <0x2a5c>
│ │ │   <4><2a14>: Abbrev Number: 14 (DW_TAG_variable)
│ │ │ -    <2a15>   DW_AT_name        : (strp) (offset: 0xc00): errStr
│ │ │ +    <2a15>   DW_AT_name        : (strp) (offset: 0xc14): errStr
│ │ │      <2a19>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <2a19>   DW_AT_decl_line   : (data2) 376
│ │ │      <2a1b>   DW_AT_decl_column : (data1) 22
│ │ │      <2a1c>   DW_AT_type        : (ref4) <0x10f6>
│ │ │      <2a20>   DW_AT_location    : (sec_offset) 0x555 (location list)
│ │ │      <2a24>   DW_AT_GNU_locviews: (sec_offset) 0x551
│ │ │   <4><2a28>: Abbrev Number: 4 (DW_TAG_call_site)
│ │ │ @@ -5454,15 +5454,15 @@
│ │ │      <2d17>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <2d17>   DW_AT_decl_line   : (data1) 187
│ │ │      <2d18>   DW_AT_decl_column : (data1) 65
│ │ │      <2d19>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <2d1d>   DW_AT_location    : (sec_offset) 0x606 (location list)
│ │ │      <2d21>   DW_AT_GNU_locviews: (sec_offset) 0x600
│ │ │   <2><2d25>: Abbrev Number: 23 (DW_TAG_variable)
│ │ │ -    <2d26>   DW_AT_name        : (strp) (offset: 0x7f5): result
│ │ │ +    <2d26>   DW_AT_name        : (strp) (offset: 0x809): result
│ │ │      <2d2a>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <2d2a>   DW_AT_decl_line   : (data1) 191
│ │ │      <2d2b>   DW_AT_decl_column : (data1) 15
│ │ │      <2d2c>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <2d30>   DW_AT_location    : (sec_offset) 0x62d (location list)
│ │ │      <2d34>   DW_AT_GNU_locviews: (sec_offset) 0x61f
│ │ │   <2><2d38>: Abbrev Number: 22 (DW_TAG_variable)
│ │ │ @@ -6043,15 +6043,15 @@
│ │ │      <340f>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <340f>   DW_AT_decl_line   : (data1) 57
│ │ │      <3410>   DW_AT_decl_column : (data1) 64
│ │ │      <3411>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <3415>   DW_AT_location    : (sec_offset) 0x821 (location list)
│ │ │      <3419>   DW_AT_GNU_locviews: (sec_offset) 0x81b
│ │ │   <2><341d>: Abbrev Number: 23 (DW_TAG_variable)
│ │ │ -    <341e>   DW_AT_name        : (strp) (offset: 0x7f5): result
│ │ │ +    <341e>   DW_AT_name        : (strp) (offset: 0x809): result
│ │ │      <3422>   DW_AT_decl_file   : (implicit_const) 1
│ │ │      <3422>   DW_AT_decl_line   : (data1) 61
│ │ │      <3423>   DW_AT_decl_column : (data1) 15
│ │ │      <3424>   DW_AT_type        : (ref4) <0xc9e>
│ │ │      <3428>   DW_AT_location    : (sec_offset) 0x846 (location list)
│ │ │      <342c>   DW_AT_GNU_locviews: (sec_offset) 0x83a
│ │ │   <2><3430>: Abbrev Number: 22 (DW_TAG_variable)
│ │ │ @@ -6574,15 +6574,15 @@
│ │ │      <3a3c>   DW_AT_name        : (strp) (offset: 0x1769): cur_refcnt
│ │ │      <3a40>   DW_AT_decl_file   : (data1) 2
│ │ │      <3a41>   DW_AT_decl_line   : (data2) 282
│ │ │      <3a43>   DW_AT_decl_column : (data1) 17
│ │ │      <3a44>   DW_AT_type        : (ref4) <0x45a>, uint32_t, __uint32_t, unsigned int
│ │ │   <2><3a48>: Abbrev Number: 0
│ │ │   <1><3a49>: Abbrev Number: 63 (DW_TAG_subprogram)
│ │ │ -    <3a4a>   DW_AT_name        : (strp) (offset: 0xc58): _Py_IsImmortal
│ │ │ +    <3a4a>   DW_AT_name        : (strp) (offset: 0xc6c): _Py_IsImmortal
│ │ │      <3a4e>   DW_AT_decl_file   : (data1) 2
│ │ │      <3a4f>   DW_AT_decl_line   : (data1) 125
│ │ │      <3a50>   DW_AT_decl_column : (data1) 36
│ │ │      <3a51>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <3a51>   DW_AT_type        : (ref4) <0x381>, int
│ │ │      <3a55>   DW_AT_inline      : (implicit_const) 3	(declared as inline and inlined)
│ │ │      <3a55>   DW_AT_sibling     : (ref4) <0x3a65>
│ │ │ @@ -6908,15 +6908,15 @@
│ │ │    Compilation Unit @ offset 0x3e18:
│ │ │     Length:        0xf13 (32-bit)
│ │ │     Version:       5
│ │ │     Unit Type:     DW_UT_compile (1)
│ │ │     Abbrev Offset: 0x6c1
│ │ │     Pointer Size:  8
│ │ │   <0><3e24>: Abbrev Number: 26 (DW_TAG_compile_unit)
│ │ │ -    <3e25>   DW_AT_producer    : (strp) (offset: 0x1d): GNU C99 16.2.0 -U _FORTIFY_SOURCE -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=3 -mno-omit-leaf-frame-pointer -mtls-dialect=gnu2 -mtune=generic -march=x86-64 -g -O2 -O3 -O3 -std=c99 -fstack-clash-protection -fzero-call-used-regs=used-gpr -fstrict-flex-arrays=1 -fstack-protector-strong -fno-omit-frame-pointer -fno-strict-overflow -fPIC -fno-lto -fvisibility=default -frandom-seed=8iy0w3bplr --param=ssp-buffer-size=4
│ │ │ +    <3e25>   DW_AT_producer    : (strp) (offset: 0x46): GNU C99 16.2.0 -U _FORTIFY_SOURCE -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=3 -mno-omit-leaf-frame-pointer -mtls-dialect=gnu2 -mtune=generic -march=x86-64 -g -O2 -O3 -O3 -std=c99 -fstack-clash-protection -fzero-call-used-regs=used-gpr -fstrict-flex-arrays=1 -fstack-protector-strong -fno-omit-frame-pointer -fno-strict-overflow -fPIC -fno-lto -fvisibility=default -frandom-seed=v7jy3irl8g --param=ssp-buffer-size=4
│ │ │      <3e29>   DW_AT_language    : (data1) 12	(ANSI C99)
│ │ │      <3e2a>   DW_AT_name        : (line_strp) (offset: 0x3af): src/util.c
│ │ │      <3e2e>   DW_AT_comp_dir    : (line_strp) (offset: 0): /build/zstd-1.5.7.3
│ │ │      <3e32>   DW_AT_low_pc      : (addr) 0x3490
│ │ │      <3e3a>   DW_AT_high_pc     : (data8) 0x35d
│ │ │      <3e42>   DW_AT_stmt_list   : (sec_offset) 0xe04
│ │ │   <1><3e46>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │ @@ -6924,15 +6924,15 @@
│ │ │      <3e4b>   DW_AT_decl_file   : (data1) 4
│ │ │      <3e4c>   DW_AT_decl_line   : (data1) 229
│ │ │      <3e4d>   DW_AT_decl_column : (data1) 23
│ │ │      <3e4e>   DW_AT_type        : (ref4) <0x3e52>, long unsigned int
│ │ │   <1><3e52>: Abbrev Number: 7 (DW_TAG_base_type)
│ │ │      <3e53>   DW_AT_byte_size   : (data1) 8
│ │ │      <3e54>   DW_AT_encoding    : (data1) 7	(unsigned)
│ │ │ -    <3e55>   DW_AT_name        : (strp) (offset: 0x7a6): long unsigned int
│ │ │ +    <3e55>   DW_AT_name        : (strp) (offset: 0x7ba): long unsigned int
│ │ │   <1><3e59>: Abbrev Number: 27 (DW_TAG_base_type)
│ │ │      <3e5a>   DW_AT_byte_size   : (data1) 4
│ │ │      <3e5b>   DW_AT_encoding    : (data1) 5	(signed)
│ │ │      <3e5c>   DW_AT_name        : (string) int
│ │ │   <1><3e60>: Abbrev Number: 7 (DW_TAG_base_type)
│ │ │      <3e61>   DW_AT_byte_size   : (data1) 8
│ │ │      <3e62>   DW_AT_encoding    : (data1) 5	(signed)
│ │ │ @@ -6940,35 +6940,35 @@
│ │ │   <1><3e67>: Abbrev Number: 7 (DW_TAG_base_type)
│ │ │      <3e68>   DW_AT_byte_size   : (data1) 8
│ │ │      <3e69>   DW_AT_encoding    : (data1) 5	(signed)
│ │ │      <3e6a>   DW_AT_name        : (strp) (offset: 0xe6b): long long int
│ │ │   <1><3e6e>: Abbrev Number: 7 (DW_TAG_base_type)
│ │ │      <3e6f>   DW_AT_byte_size   : (data1) 4
│ │ │      <3e70>   DW_AT_encoding    : (data1) 7	(unsigned)
│ │ │ -    <3e71>   DW_AT_name        : (strp) (offset: 0x7ab): unsigned int
│ │ │ +    <3e71>   DW_AT_name        : (strp) (offset: 0x7bf): unsigned int
│ │ │   <1><3e75>: Abbrev Number: 28 (DW_TAG_pointer_type)
│ │ │      <3e76>   DW_AT_byte_size   : (data1) 8
│ │ │   <1><3e77>: Abbrev Number: 7 (DW_TAG_base_type)
│ │ │      <3e78>   DW_AT_byte_size   : (data1) 1
│ │ │      <3e79>   DW_AT_encoding    : (data1) 8	(unsigned char)
│ │ │ -    <3e7a>   DW_AT_name        : (strp) (offset: 0x1c1): unsigned char
│ │ │ +    <3e7a>   DW_AT_name        : (strp) (offset: 0x26): unsigned char
│ │ │   <1><3e7e>: Abbrev Number: 7 (DW_TAG_base_type)
│ │ │      <3e7f>   DW_AT_byte_size   : (data1) 2
│ │ │      <3e80>   DW_AT_encoding    : (data1) 7	(unsigned)
│ │ │      <3e81>   DW_AT_name        : (strp) (offset: 0x1f1): short unsigned int
│ │ │   <1><3e85>: Abbrev Number: 7 (DW_TAG_base_type)
│ │ │      <3e86>   DW_AT_byte_size   : (data1) 1
│ │ │      <3e87>   DW_AT_encoding    : (data1) 6	(signed char)
│ │ │ -    <3e88>   DW_AT_name        : (strp) (offset: 0x1c3): signed char
│ │ │ +    <3e88>   DW_AT_name        : (strp) (offset: 0x28): signed char
│ │ │   <1><3e8c>: Abbrev Number: 7 (DW_TAG_base_type)
│ │ │      <3e8d>   DW_AT_byte_size   : (data1) 2
│ │ │      <3e8e>   DW_AT_encoding    : (data1) 5	(signed)
│ │ │      <3e8f>   DW_AT_name        : (strp) (offset: 0x204): short int
│ │ │   <1><3e93>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │ -    <3e94>   DW_AT_name        : (strp) (offset: 0xb64): __uint64_t
│ │ │ +    <3e94>   DW_AT_name        : (strp) (offset: 0xb78): __uint64_t
│ │ │      <3e98>   DW_AT_decl_file   : (data1) 5
│ │ │      <3e99>   DW_AT_decl_line   : (data1) 45
│ │ │      <3e9a>   DW_AT_decl_column : (data1) 27
│ │ │      <3e9b>   DW_AT_type        : (ref4) <0x3e52>, long unsigned int
│ │ │   <1><3e9f>: Abbrev Number: 8 (DW_TAG_typedef)
│ │ │      <3ea0>   DW_AT_name        : (strp) (offset: 0x2902): __off_t
│ │ │      <3ea4>   DW_AT_decl_file   : (data1) 5
│ │ │ @@ -6991,15 +6991,15 @@
│ │ │      <3ec4>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <3ec4>   DW_AT_type        : (ref4) <0x3ecd>, char
│ │ │   <1><3ec8>: Abbrev Number: 14 (DW_TAG_restrict_type)
│ │ │      <3ec9>   DW_AT_type        : (ref4) <0x3ec3>
│ │ │   <1><3ecd>: Abbrev Number: 7 (DW_TAG_base_type)
│ │ │      <3ece>   DW_AT_byte_size   : (data1) 1
│ │ │      <3ecf>   DW_AT_encoding    : (data1) 6	(signed char)
│ │ │ -    <3ed0>   DW_AT_name        : (strp) (offset: 0x1ca): char
│ │ │ +    <3ed0>   DW_AT_name        : (strp) (offset: 0x2f): char
│ │ │   <1><3ed4>: Abbrev Number: 21 (DW_TAG_const_type)
│ │ │      <3ed5>   DW_AT_type        : (ref4) <0x3ecd>, char
│ │ │   <1><3ed9>: Abbrev Number: 29 (DW_TAG_structure_type)
│ │ │      <3eda>   DW_AT_name        : (strp) (offset: 0x274d): _IO_FILE
│ │ │      <3ede>   DW_AT_byte_size   : (data1) 216
│ │ │      <3edf>   DW_AT_decl_file   : (data1) 6
│ │ │      <3ee0>   DW_AT_decl_line   : (data1) 51
│ │ │ @@ -7963,15 +7963,15 @@
│ │ │      <4611>   DW_AT_byte_size   : (implicit_const) 8
│ │ │      <4611>   DW_AT_type        : (ref4) <0x3ed4>, char
│ │ │   <1><4615>: Abbrev Number: 14 (DW_TAG_restrict_type)
│ │ │      <4616>   DW_AT_type        : (ref4) <0x4610>
│ │ │   <1><461a>: Abbrev Number: 21 (DW_TAG_const_type)
│ │ │      <461b>   DW_AT_type        : (ref4) <0x4610>
│ │ │   <1><461f>: Abbrev Number: 15 (DW_TAG_variable)
│ │ │ -    <4620>   DW_AT_name        : (strp) (offset: 0xced): numLogicalCores
│ │ │ +    <4620>   DW_AT_name        : (strp) (offset: 0xd01): numLogicalCores
│ │ │      <4624>   DW_AT_decl_file   : (data1) 9
│ │ │      <4625>   DW_AT_decl_line   : (data1) 74
│ │ │      <4626>   DW_AT_decl_column : (data1) 36
│ │ │      <4627>   DW_AT_type        : (ref4) <0x3e59>, int
│ │ │      <462b>   DW_AT_location    : (exprloc) 9 byte block: 3 64 75 0 0 0 0 0 0 	(DW_OP_addr: 7564)
│ │ │   <1><4635>: Abbrev Number: 15 (DW_TAG_variable)
│ │ │      <4636>   DW_AT_name        : (strp) (offset: 0x1426): lastTimeCached
│ │ │ @@ -8201,37 +8201,37 @@
│ │ │      <47e1>   DW_AT_type        : (ref4) <0x3e59>, int
│ │ │      <47e5>   DW_AT_low_pc      : (addr) 0x37e0
│ │ │      <47ed>   DW_AT_high_pc     : (data8) 0xd
│ │ │      <47f5>   DW_AT_frame_base  : (exprloc) 1 byte block: 9c 	(DW_OP_call_frame_cfa)
│ │ │      <47f7>   DW_AT_call_all_calls: (flag_present) 1
│ │ │   <1><47f7>: Abbrev Number: 34 (DW_TAG_subprogram)
│ │ │      <47f8>   DW_AT_external    : (flag_present) 1
│ │ │ -    <47f8>   DW_AT_name        : (strp) (offset: 0x7dc): UTIL_setCpuCoresCacheTTL
│ │ │ +    <47f8>   DW_AT_name        : (strp) (offset: 0x7f0): UTIL_setCpuCoresCacheTTL
│ │ │      <47fc>   DW_AT_decl_file   : (data1) 1
│ │ │      <47fd>   DW_AT_decl_line   : (data2) 307
│ │ │      <47ff>   DW_AT_decl_column : (data1) 5
│ │ │      <4800>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <4800>   DW_AT_type        : (ref4) <0x3e59>, int
│ │ │      <4804>   DW_AT_low_pc      : (addr) 0x37d0
│ │ │      <480c>   DW_AT_high_pc     : (data8) 0xb
│ │ │      <4814>   DW_AT_frame_base  : (exprloc) 1 byte block: 9c 	(DW_OP_call_frame_cfa)
│ │ │      <4816>   DW_AT_call_all_calls: (flag_present) 1
│ │ │      <4816>   DW_AT_sibling     : (ref4) <0x4830>
│ │ │   <2><481a>: Abbrev Number: 35 (DW_TAG_formal_parameter)
│ │ │ -    <481b>   DW_AT_name        : (strp) (offset: 0xc67): cacheTTL
│ │ │ +    <481b>   DW_AT_name        : (strp) (offset: 0xc7b): cacheTTL
│ │ │      <481f>   DW_AT_decl_file   : (data1) 1
│ │ │      <4820>   DW_AT_decl_line   : (data2) 307
│ │ │      <4822>   DW_AT_decl_column : (data1) 34
│ │ │      <4823>   DW_AT_type        : (ref4) <0x3e59>, int
│ │ │      <4827>   DW_AT_location    : (sec_offset) 0xb41 (location list)
│ │ │      <482b>   DW_AT_GNU_locviews: (sec_offset) 0xb3d
│ │ │   <2><482f>: Abbrev Number: 0
│ │ │   <1><4830>: Abbrev Number: 36 (DW_TAG_subprogram)
│ │ │      <4831>   DW_AT_external    : (flag_present) 1
│ │ │ -    <4831>   DW_AT_name        : (strp) (offset: 0xcae): UTIL_countAvailableCores
│ │ │ +    <4831>   DW_AT_name        : (strp) (offset: 0xcc2): UTIL_countAvailableCores
│ │ │      <4835>   DW_AT_decl_file   : (data1) 1
│ │ │      <4836>   DW_AT_decl_line   : (data1) 148
│ │ │      <4837>   DW_AT_decl_column : (data1) 5
│ │ │      <4838>   DW_AT_prototyped  : (flag_present) 1
│ │ │      <4838>   DW_AT_type        : (ref4) <0x3e59>, int
│ │ │      <483c>   DW_AT_low_pc      : (addr) 0x3490
│ │ │      <4844>   DW_AT_high_pc     : (data8) 0x33d
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -44,15 +44,15 @@
│ │ │  reset_cContext
│ │ │  PyInit_zstd
│ │ │  PyModuleDef_Init
│ │ │  libzstd.so.1
│ │ │  libc.so.6
│ │ │  GLIBC_2.4
│ │ │  GLIBC_2.2.5
│ │ │ -/nix/store/8iy0w3bplr1lf7f35k7lrllmf9bh458j-python3.14-zstd-1.5.7.3/lib:/nix/store/k9j95q6b9888dhfj4ymxxjh2m3ibdsyp-zstd-1.5.7/lib:/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib:/nix/store/4xqn7w1bzyqq6sbdwsa2kq6718vj9f6g-gcc-16.2.0-lib/lib
│ │ │ +/nix/store/v7jy3irl8ginrlal9i63pcnrl5cby5xq-python3.14-zstd-1.5.7.3/lib:/nix/store/k9j95q6b9888dhfj4ymxxjh2m3ibdsyp-zstd-1.5.7/lib:/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib:/nix/store/4xqn7w1bzyqq6sbdwsa2kq6718vj9f6g-gcc-16.2.0-lib/lib
│ │ │  siblingsL
│ │ │  cpu coreL
│ │ │  processo
│ │ │  ZSTD module->traverse
│ │ │  ZSTD module->clear
│ │ │  got Compression level:%d
│ │ │  Compression min level:%d
│ │ │ @@ -133,19 +133,19 @@
│ │ │  ZSTD_with_asm(): int -- Returns 0 or 1 if ZSTD library build with assembler support.
│ │ │  Stored static numLogicalCores: %d
│ │ │  Sysconf read fail. numLogicalCores: %d
│ │ │  Sysconf readed. numLogicalCores: %d
│ │ │  Cpuinfo not open. numLogicalCores: %d
│ │ │  Cpuinfo found processor lines: %d
│ │ │  GCC: (GNU) 16.2.0
│ │ │ -GNU C99 16.2.0 -U _FORTIFY_SOURCE -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=3 -mno-omit-leaf-frame-pointer -mtls-dialect=gnu2 -mtune=generic -march=x86-64 -g -O2 -O3 -O3 -std=c99 -fstack-clash-protection -fzero-call-used-regs=used-gpr -fstrict-flex-arrays=1 -fstack-protector-strong -fno-omit-frame-pointer -fno-strict-overflow -fPIC -fno-lto -fvisibility=default -frandom-seed=8iy0w3bplr --param=ssp-buffer-size=4
│ │ │  printd2e
│ │ │  unsigned char
│ │ │  printd2i
│ │ │  printd2n
│ │ │ +GNU C99 16.2.0 -U _FORTIFY_SOURCE -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=3 -mno-omit-leaf-frame-pointer -mtls-dialect=gnu2 -mtune=generic -march=x86-64 -g -O2 -O3 -O3 -std=c99 -fstack-clash-protection -fzero-call-used-regs=used-gpr -fstrict-flex-arrays=1 -fstack-protector-strong -fno-omit-frame-pointer -fno-strict-overflow -fPIC -fno-lto -fvisibility=default -frandom-seed=v7jy3irl8g --param=ssp-buffer-size=4
│ │ │  printdes
│ │ │  short unsigned int
│ │ │  short int
│ │ │  seek_frame
│ │ │  py_zstd_min_compression_level
│ │ │  source_size
│ │ │  _PyStackChunk
│ │ │ @@ -206,14 +206,15 @@
│ │ │  py_zstd_is_debug_info_enabled
│ │ │  tp_watched
│ │ │  destructor
│ │ │  PyUnicode_FromFormat
│ │ │  py_zstd_default_compression_level
│ │ │  debugger_script_path
│ │ │  _PyErr_StackItem
│ │ │ +ZSTD_c_targetLength
│ │ │  tp_getattr
│ │ │  nb_inplace_xor
│ │ │  vectorcallfunc
│ │ │  nb_inplace_add
│ │ │  descrsetfunc
│ │ │  ZSTD_c_compressionLevel
│ │ │  py_zstd_stop_cpu_cores_cache
│ │ │ @@ -296,15 +297,14 @@
│ │ │  sq_inplace_concat
│ │ │  numLogicalCores
│ │ │  ob_refcnt_full
│ │ │  traverseproc
│ │ │  nb_negative
│ │ │  py_zstd_library_version_compiled
│ │ │  nb_power
│ │ │ -ZSTD_c_targetLength
│ │ │  ZSTD_DCtx_s
│ │ │  async_gen_finalizer
│ │ │  nb_inplace_rshift
│ │ │  _typeobject
│ │ │  nb_absolute
│ │ │  am_aiter
│ │ │  py_zstd_is_debug_enabled
│ │ ├── readelf --wide --decompress --hex-dump=.dynstr {}
│ │ │ @@ -56,17 +56,17 @@
│ │ │    0x00000d78 65665f49 6e697400 74696d65 00737973 ef_Init.time.sys
│ │ │    0x00000d88 636f6e66 00666f70 656e0066 656f6600 conf.fopen.feof.
│ │ │    0x00000d98 66676574 73007374 72636872 0066636c fgets.strchr.fcl
│ │ │    0x00000da8 6f736500 73747274 6f6c0066 6572726f ose.strtol.ferro
│ │ │    0x00000db8 72006c69 627a7374 642e736f 2e31006c r.libzstd.so.1.l
│ │ │    0x00000dc8 6962632e 736f2e36 00474c49 42435f32 ibc.so.6.GLIBC_2
│ │ │    0x00000dd8 2e340047 4c494243 5f322e32 2e35002f .4.GLIBC_2.2.5./
│ │ │ -  0x00000de8 6e69782f 73746f72 652f3869 79307733 nix/store/8iy0w3
│ │ │ -  0x00000df8 62706c72 316c6637 6633356b 376c726c bplr1lf7f35k7lrl
│ │ │ -  0x00000e08 6c6d6639 62683435 386a2d70 7974686f lmf9bh458j-pytho
│ │ │ +  0x00000de8 6e69782f 73746f72 652f7637 6a793369 nix/store/v7jy3i
│ │ │ +  0x00000df8 726c3867 696e726c 616c3969 36337063 rl8ginrlal9i63pc
│ │ │ +  0x00000e08 6e726c35 63627935 78712d70 7974686f nrl5cby5xq-pytho
│ │ │    0x00000e18 6e332e31 342d7a73 74642d31 2e352e37 n3.14-zstd-1.5.7
│ │ │    0x00000e28 2e332f6c 69623a2f 6e69782f 73746f72 .3/lib:/nix/stor
│ │ │    0x00000e38 652f6b39 6a393571 36623938 38386468 e/k9j95q6b9888dh
│ │ │    0x00000e48 666a3479 6d78786a 68326d33 69626473 fj4ymxxjh2m3ibds
│ │ │    0x00000e58 79702d7a 7374642d 312e352e 372f6c69 yp-zstd-1.5.7/li
│ │ │    0x00000e68 623a2f6e 69782f73 746f7265 2f373534 b:/nix/store/754
│ │ │    0x00000e78 6d6e7869 69696633 71356a6d 35717663 mnxiiif3q5jm5qvc
│ │ ├── readelf --wide --decompress --string-dump=.debug_str {}
│ │ │ @@ -1,18 +1,18 @@
│ │ │  
│ │ │  String dump of section '.debug_str':
│ │ │    [     0]  printdi
│ │ │    [     8]  printdn
│ │ │    [    10]  printd2
│ │ │    [    18]  done
│ │ │ -  [    1d]  GNU C99 16.2.0 -U _FORTIFY_SOURCE -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=3 -mno-omit-leaf-frame-pointer -mtls-dialect=gnu2 -mtune=generic -march=x86-64 -g -O2 -O3 -O3 -std=c99 -fstack-clash-protection -fzero-call-used-regs=used-gpr -fstrict-flex-arrays=1 -fstack-protector-strong -fno-omit-frame-pointer -fno-strict-overflow -fPIC -fno-lto -fvisibility=default -frandom-seed=8iy0w3bplr --param=ssp-buffer-size=4
│ │ │ -  [   1b8]  printd2e
│ │ │ -  [   1c1]  unsigned char
│ │ │ -  [   1cf]  printd2i
│ │ │ -  [   1d8]  printd2n
│ │ │ +  [    1d]  printd2e
│ │ │ +  [    26]  unsigned char
│ │ │ +  [    34]  printd2i
│ │ │ +  [    3d]  printd2n
│ │ │ +  [    46]  GNU C99 16.2.0 -U _FORTIFY_SOURCE -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=3 -mno-omit-leaf-frame-pointer -mtls-dialect=gnu2 -mtune=generic -march=x86-64 -g -O2 -O3 -O3 -std=c99 -fstack-clash-protection -fzero-call-used-regs=used-gpr -fstrict-flex-arrays=1 -fstack-protector-strong -fno-omit-frame-pointer -fno-strict-overflow -fPIC -fno-lto -fvisibility=default -frandom-seed=v7jy3irl8g --param=ssp-buffer-size=4
│ │ │    [   1e1]  printdes
│ │ │    [   1ea]  printd
│ │ │    [   1f1]  short unsigned int
│ │ │    [   204]  short int
│ │ │    [   20e]  printde
│ │ │    [   216]  seek_frame
│ │ │    [   221]  m_index
│ │ │ @@ -93,123 +93,123 @@
│ │ │    [   66e]  destructor
│ │ │    [   679]  PyUnicode_FromFormat
│ │ │    [   68e]  active
│ │ │    [   695]  py_zstd_default_compression_level
│ │ │    [   6b7]  debugger_script_path
│ │ │    [   6cc]  ob_sval
│ │ │    [   6d4]  _PyErr_StackItem
│ │ │ -  [   6e5]  m_free
│ │ │ -  [   6ec]  sq_item
│ │ │ -  [   6f4]  tp_getattr
│ │ │ -  [   6ff]  nb_inplace_xor
│ │ │ -  [   70e]  m_name
│ │ │ -  [   715]  vectorcallfunc
│ │ │ -  [   724]  am_send
│ │ │ -  [   72c]  nb_inplace_add
│ │ │ -  [   73b]  descrsetfunc
│ │ │ -  [   748]  ZSTD_c_compressionLevel
│ │ │ -  [   760]  ob_base
│ │ │ -  [   768]  py_zstd_stop_cpu_cores_cache
│ │ │ -  [   785]  PyBytesObject
│ │ │ -  [   793]  tp_iter
│ │ │ -  [   79b]  nb_or
│ │ │ -  [   7a1]  long long unsigned int
│ │ │ -  [   7b8]  nb_inplace_remainder
│ │ │ -  [   7cd]  ZSTD_maxCLevel
│ │ │ -  [   7dc]  UTIL_setCpuCoresCacheTTL
│ │ │ -  [   7f5]  result
│ │ │ -  [   7fc]  py_recursion_limit
│ │ │ -  [   80f]  ZSTD_outBuffer
│ │ │ -  [   81e]  ZSTD_c_minMatch
│ │ │ -  [   82e]  nb_multiply
│ │ │ -  [   83a]  tp_getattro
│ │ │ -  [   846]  initproc
│ │ │ -  [   84f]  tp_as_async
│ │ │ -  [   85b]  critical_section
│ │ │ -  [   86c]  tp_base
│ │ │ -  [   874]  _stack_chunk
│ │ │ -  [   881]  tp_iternext
│ │ │ -  [   88d]  tp_weaklistoffset
│ │ │ -  [   89f]  _Float64
│ │ │ -  [   8a8]  closure
│ │ │ -  [   8b0]  am_await
│ │ │ -  [   8b9]  __uint16_t
│ │ │ -  [   8c4]  eval_breaker
│ │ │ -  [   8d1]  nb_inplace_floor_divide
│ │ │ -  [   8e9]  vret
│ │ │ -  [   8ee]  inquiry
│ │ │ -  [   8f6]  releasebufferproc
│ │ │ -  [   908]  interp
│ │ │ -  [   90f]  tp_vectorcall
│ │ │ -  [   91d]  tp_cache
│ │ │ -  [   926]  exc_state
│ │ │ -  [   930]  nb_positive
│ │ │ -  [   93c]  PYGEN_RETURN
│ │ │ -  [   949]  ZSTD_outBuffer_s
│ │ │ -  [   95a]  py_zstd_is_debug_error_enabled
│ │ │ -  [   979]  processed
│ │ │ -  [   983]  tp_setattro
│ │ │ -  [   98f]  py_recursion_remaining
│ │ │ -  [   9a6]  ZSTD_c_experimentalParam10
│ │ │ -  [   9c1]  ZSTD_c_experimentalParam11
│ │ │ -  [   9dc]  ZSTD_c_experimentalParam12
│ │ │ -  [   9f7]  ZSTD_c_experimentalParam13
│ │ │ -  [   a12]  ZSTD_c_experimentalParam14
│ │ │ -  [   a2d]  ZSTD_c_experimentalParam15
│ │ │ -  [   a48]  ZSTD_c_experimentalParam16
│ │ │ -  [   a63]  ZSTD_c_experimentalParam17
│ │ │ -  [   a7e]  ZSTD_c_experimentalParam18
│ │ │ -  [   a99]  ZSTD_c_experimentalParam19
│ │ │ -  [   ab4]  py_zstd_library_external
│ │ │ -  [   acd]  frame_size
│ │ │ -  [   ad8]  initialized
│ │ │ -  [   ae4]  PYGEN_NEXT
│ │ │ -  [   aef]  current_executor
│ │ │ -  [   b00]  nb_inplace_matrix_multiply
│ │ │ -  [   b1b]  PyModule_AddObject
│ │ │ -  [   b2e]  tp_alloc
│ │ │ -  [   b37]  delete_later
│ │ │ -  [   b44]  PyEval_SaveThread
│ │ │ -  [   b56]  getter
│ │ │ -  [   b5d]  tp_mro
│ │ │ -  [   b64]  __uint64_t
│ │ │ -  [   b6f]  was_sq_slice
│ │ │ -  [   b7c]  ZSTD_c_strategy
│ │ │ -  [   b8c]  tp_methods
│ │ │ -  [   b97]  _Py_Dealloc
│ │ │ -  [   ba3]  tp_subclasses
│ │ │ -  [   bb1]  PyTypeObject
│ │ │ -  [   bbe]  ZSTD_defaultCLevel
│ │ │ -  [   bd1]  myextension_clear
│ │ │ -  [   be3]  recursion_headroom
│ │ │ -  [   bf6]  nb_divmod
│ │ │ -  [   c00]  errStr
│ │ │ -  [   c07]  Py_ssize_t
│ │ │ -  [   c12]  ZSTD_c_experimentalParam20
│ │ │ -  [   c2d]  ZSTD_freeCCtx
│ │ │ -  [   c3b]  ZSTD_findFrameCompressedSize
│ │ │ -  [   c58]  _Py_IsImmortal
│ │ │ -  [   c67]  cacheTTL
│ │ │ -  [   c70]  m_traverse
│ │ │ -  [   c7b]  _status
│ │ │ -  [   c83]  ZstdMethods
│ │ │ -  [   c8f]  ZSTD_inBuffer
│ │ │ -  [   c9d]  __int32_t
│ │ │ -  [   ca7]  module
│ │ │ -  [   cae]  UTIL_countAvailableCores
│ │ │ -  [   cc7]  nb_invert
│ │ │ -  [   cd1]  Py_buffer
│ │ │ -  [   cdb]  sq_inplace_concat
│ │ │ -  [   ced]  numLogicalCores
│ │ │ -  [   cfd]  ob_refcnt_full
│ │ │ -  [   d0c]  traverseproc
│ │ │ -  [   d19]  nb_negative
│ │ │ -  [   d25]  py_zstd_library_version_compiled
│ │ │ -  [   d46]  nb_power
│ │ │ -  [   d4f]  ZSTD_c_targetLength
│ │ │ +  [   6e5]  ZSTD_c_targetLength
│ │ │ +  [   6f9]  m_free
│ │ │ +  [   700]  sq_item
│ │ │ +  [   708]  tp_getattr
│ │ │ +  [   713]  nb_inplace_xor
│ │ │ +  [   722]  m_name
│ │ │ +  [   729]  vectorcallfunc
│ │ │ +  [   738]  am_send
│ │ │ +  [   740]  nb_inplace_add
│ │ │ +  [   74f]  descrsetfunc
│ │ │ +  [   75c]  ZSTD_c_compressionLevel
│ │ │ +  [   774]  ob_base
│ │ │ +  [   77c]  py_zstd_stop_cpu_cores_cache
│ │ │ +  [   799]  PyBytesObject
│ │ │ +  [   7a7]  tp_iter
│ │ │ +  [   7af]  nb_or
│ │ │ +  [   7b5]  long long unsigned int
│ │ │ +  [   7cc]  nb_inplace_remainder
│ │ │ +  [   7e1]  ZSTD_maxCLevel
│ │ │ +  [   7f0]  UTIL_setCpuCoresCacheTTL
│ │ │ +  [   809]  result
│ │ │ +  [   810]  py_recursion_limit
│ │ │ +  [   823]  ZSTD_outBuffer
│ │ │ +  [   832]  ZSTD_c_minMatch
│ │ │ +  [   842]  nb_multiply
│ │ │ +  [   84e]  tp_getattro
│ │ │ +  [   85a]  initproc
│ │ │ +  [   863]  tp_as_async
│ │ │ +  [   86f]  critical_section
│ │ │ +  [   880]  tp_base
│ │ │ +  [   888]  _stack_chunk
│ │ │ +  [   895]  tp_iternext
│ │ │ +  [   8a1]  tp_weaklistoffset
│ │ │ +  [   8b3]  _Float64
│ │ │ +  [   8bc]  closure
│ │ │ +  [   8c4]  am_await
│ │ │ +  [   8cd]  __uint16_t
│ │ │ +  [   8d8]  eval_breaker
│ │ │ +  [   8e5]  nb_inplace_floor_divide
│ │ │ +  [   8fd]  vret
│ │ │ +  [   902]  inquiry
│ │ │ +  [   90a]  releasebufferproc
│ │ │ +  [   91c]  interp
│ │ │ +  [   923]  tp_vectorcall
│ │ │ +  [   931]  tp_cache
│ │ │ +  [   93a]  exc_state
│ │ │ +  [   944]  nb_positive
│ │ │ +  [   950]  PYGEN_RETURN
│ │ │ +  [   95d]  ZSTD_outBuffer_s
│ │ │ +  [   96e]  py_zstd_is_debug_error_enabled
│ │ │ +  [   98d]  processed
│ │ │ +  [   997]  tp_setattro
│ │ │ +  [   9a3]  py_recursion_remaining
│ │ │ +  [   9ba]  ZSTD_c_experimentalParam10
│ │ │ +  [   9d5]  ZSTD_c_experimentalParam11
│ │ │ +  [   9f0]  ZSTD_c_experimentalParam12
│ │ │ +  [   a0b]  ZSTD_c_experimentalParam13
│ │ │ +  [   a26]  ZSTD_c_experimentalParam14
│ │ │ +  [   a41]  ZSTD_c_experimentalParam15
│ │ │ +  [   a5c]  ZSTD_c_experimentalParam16
│ │ │ +  [   a77]  ZSTD_c_experimentalParam17
│ │ │ +  [   a92]  ZSTD_c_experimentalParam18
│ │ │ +  [   aad]  ZSTD_c_experimentalParam19
│ │ │ +  [   ac8]  py_zstd_library_external
│ │ │ +  [   ae1]  frame_size
│ │ │ +  [   aec]  initialized
│ │ │ +  [   af8]  PYGEN_NEXT
│ │ │ +  [   b03]  current_executor
│ │ │ +  [   b14]  nb_inplace_matrix_multiply
│ │ │ +  [   b2f]  PyModule_AddObject
│ │ │ +  [   b42]  tp_alloc
│ │ │ +  [   b4b]  delete_later
│ │ │ +  [   b58]  PyEval_SaveThread
│ │ │ +  [   b6a]  getter
│ │ │ +  [   b71]  tp_mro
│ │ │ +  [   b78]  __uint64_t
│ │ │ +  [   b83]  was_sq_slice
│ │ │ +  [   b90]  ZSTD_c_strategy
│ │ │ +  [   ba0]  tp_methods
│ │ │ +  [   bab]  _Py_Dealloc
│ │ │ +  [   bb7]  tp_subclasses
│ │ │ +  [   bc5]  PyTypeObject
│ │ │ +  [   bd2]  ZSTD_defaultCLevel
│ │ │ +  [   be5]  myextension_clear
│ │ │ +  [   bf7]  recursion_headroom
│ │ │ +  [   c0a]  nb_divmod
│ │ │ +  [   c14]  errStr
│ │ │ +  [   c1b]  Py_ssize_t
│ │ │ +  [   c26]  ZSTD_c_experimentalParam20
│ │ │ +  [   c41]  ZSTD_freeCCtx
│ │ │ +  [   c4f]  ZSTD_findFrameCompressedSize
│ │ │ +  [   c6c]  _Py_IsImmortal
│ │ │ +  [   c7b]  cacheTTL
│ │ │ +  [   c84]  m_traverse
│ │ │ +  [   c8f]  _status
│ │ │ +  [   c97]  ZstdMethods
│ │ │ +  [   ca3]  ZSTD_inBuffer
│ │ │ +  [   cb1]  __int32_t
│ │ │ +  [   cbb]  module
│ │ │ +  [   cc2]  UTIL_countAvailableCores
│ │ │ +  [   cdb]  nb_invert
│ │ │ +  [   ce5]  Py_buffer
│ │ │ +  [   cef]  sq_inplace_concat
│ │ │ +  [   d01]  numLogicalCores
│ │ │ +  [   d11]  ob_refcnt_full
│ │ │ +  [   d20]  traverseproc
│ │ │ +  [   d2d]  nb_negative
│ │ │ +  [   d39]  py_zstd_library_version_compiled
│ │ │ +  [   d5a]  nb_power
│ │ │    [   d63]  ZSTD_DCtx_s
│ │ │    [   d6f]  async_gen_finalizer
│ │ │    [   d83]  nb_inplace_rshift
│ │ │    [   d95]  tracing
│ │ │    [   d9d]  _typeobject
│ │ │    [   da9]  nb_absolute
│ │ │    [   db5]  am_aiter
│ ├── zstd-1.5.7.3.dist-info/RECORD
│ │ @@ -1,6 +1,6 @@
│ │ -zstd.cpython-314-x86_64-linux-gnu.so,sha256=vsKSnmIxizMQ-QJGmZZZXzADoVQnGnOljFKckJwDIfQ,76160
│ │ +zstd.cpython-314-x86_64-linux-gnu.so,sha256=bCAaTQZt87L-dMYvt8VRFp2vTBFXDwPbHdbhtWWAjgs,76160
│ │  zstd-1.5.7.3.dist-info/licenses/LICENSE,sha256=A_byUM9rQx6EXwW0ZpyOoWagiM-m96eBsAQlTo2z6iw,1320
│ │  zstd-1.5.7.3.dist-info/METADATA,sha256=L1FzGYQ-po0i_5uLMzYSGsDCFR6utH-nZGEsJCgpUm0,29487
│ │  zstd-1.5.7.3.dist-info/WHEEL,sha256=sKJkxx9kzGnS2AMgqhPd2mLAXHg9xh02rMSdVE3hE9A,104
│ │  zstd-1.5.7.3.dist-info/top_level.txt,sha256=DhQX04hbm3dWgbCywpue8ejkkSuxZjpZGkVlo8ca-jM,5
│ │  zstd-1.5.7.3.dist-info/RECORD,,
│ ├── stat {}
│ │ @@ -1,7 +1,7 @@
│ │  
│ │ -  Size: 38575     	Blocks: 80         IO Block: 4096   regular file
│ │ +  Size: 38566     	Blocks: 80         IO Block: 4096   regular file
│ │  Device: 259,3	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │  
│ │  Modify: 1970-01-01 00:00:01.000000000 +0000

```
