From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pymupdf @ 1.24.10 on Darwin
Date: Fri, 01 Nov 2024 05:02:58 +0000
Message-ID: <350072.c2451298263@nixpkgs.nixlore.dev>
In-Reply-To: <350072@nixpkgs.nixlore.dev>
References: <350072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350072#issuecomment-2451298263
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue happens due to pymupdf loading the tesseract library which is not codesigned.

This can be seen in the crash report in macOS Console.App:
```
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------

Process:               python3.12 [28717]
Path:                  /Volumes/VOLUME/*/python3.12
Identifier:            python3.12
Version:               ???
Code Type:             ARM-64 (Native)
Parent Process:        fish [14635]
Responsible:           iTerm2 [11013]
User ID:               502

Date/Time:             2024-11-01 05:23:33.0894 +0100
OS Version:            macOS 15.0.1 (24A348)
Report Version:        12

Time Awake Since Boot: 1000000 seconds
Time Since Wake:       1038260 seconds

System Integrity Protection: enabled

Crashed Thread:        0  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_BAD_ACCESS (SIGKILL (Code Signature Invalid))
Exception Codes:       UNKNOWN_0x32 at 0x0000000102690000
Exception Codes:       0x0000000000000032, 0x0000000102690000

Termination Reason:    Namespace CODESIGNING, Code 2 Invalid Page

VM Region Info: 0x102690000 is in 0x102690000-0x1028c0000;  bytes after start: 0  bytes before end: 2293759
      REGION TYPE                    START - END         [ VSIZE] PRT/MAX SHRMOD  REGION DETAIL
      mapped file                 10235c000-102690000    [ 3280K] r--/rwx SM=COW  Object_id=ef68854c
--->  mapped file                 102690000-1028c0000    [ 2240K] r-x/rwx SM=COW  Object_id=ef68854c
      VM_ALLOCATE (reserved)      1028c0000-1029c4000    [ 1040K] rw-/rwx SM=NUL  reserved VM address space (unallocated)
[...]
```

The last file accessed before loading pymupdf (via `sudo fs_usage -f filesys python3.12`):
```
[...]
05:27:36  open              daajpvv-tesseract-5.3.4/lib/libtesseract.5.dylib    0.000021   python3.12
05:27:36  fcntl                                                                 0.000001   python3.12
05:27:36  close                                                                 0.000001   python3.12
05:27:36  stat64            daajpvv-tesseract-5.3.4/lib/libtesseract.5.dylib    0.000002   python3.12
05:27:36  stat64            daajpvv-tesseract-5.3.4/lib/libtesseract.5.dylib    0.000002   python3.12
05:27:36  open              daajpvv-tesseract-5.3.4/lib/libtesseract.5.dylib    0.000009   python3.12
05:27:36  fcntl                                                                 0.000001   python3.12
05:27:36  close                                                                 0.000001   python3.12
05:27:36  exit                                                                  0.000018   python3.12
```

I'm pushing a PR to fix the underlying tesseract issue in a minute.
