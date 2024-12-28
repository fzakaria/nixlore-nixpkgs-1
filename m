From: "tschan" <tschan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hplip
Date: Sat, 28 Dec 2024 14:20:21 +0000
Message-ID: <368824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368824
X-GitHub-Login: tschan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build github:nixos/nixpkgs/634fd46801442d760e09493a794c4f15db2d0cbb#hplip`

## Build log

Build Log
```
[...]

In file included from prnt/hpijs/hpcupsfax.h:34,
                 from prnt/hpijs/hpcupsfax.cpp:55:
/nix/store/ivby07lcyrl8qb23yiyws0l9dxbg6386-cups-2.4.11-dev/include/cups/ppd.h:390:26: note: declared here
  390 | extern ppd_file_t       *ppdOpenFile(const char *filename) _CUPS_DEPRECATED_1_6_MSG("Use cupsCopyDestInfo and friends instead.");
      |                          ^~~~~~~~~~~
prnt/hpijs/hpcupsfax.cpp:700:29: warning: ‘ppd_attr_t* ppdFindAttr(ppd_file_t*, const char*, const char*)’ is deprecated: Use cupsCopyDestInfo and friends instead. [-Wdeprecated-declarations]
  700 |     if ((attr = ppdFindAttr (ppd, "cupsModelName", NULL)) == NULL ||
      |                 ~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ivby07lcyrl8qb23yiyws0l9dxbg6386-cups-2.4.11-dev/include/cups/ppd.h:400:26: note: declared here
  400 | extern ppd_attr_t       *ppdFindAttr(ppd_file_t *ppd, const char *name,
      |                          ^~~~~~~~~~~
prnt/hpijs/hpcupsfax.cpp:703:18: warning: ‘void ppdClose(ppd_file_t*)’ is deprecated: Use cupsCopyDestInfo and friends instead. [-Wdeprecated-declarations]
  703 |         ppdClose (ppd);
      |         ~~~~~~~~~^~~~~
/nix/store/ivby07lcyrl8qb23yiyws0l9dxbg6386-cups-2.4.11-dev/include/cups/ppd.h:365:25: note: declared here
  365 | extern void             ppdClose(ppd_file_t *ppd) _CUPS_DEPRECATED_1_6_MSG("Use cupsCopyDestInfo and friends instead.");
      |                         ^~~~~~~~
prnt/hpijs/hpcupsfax.cpp:711:29: warning: ‘ppd_attr_t* ppdFindAttr(ppd_file_t*, const char*, const char*)’ is deprecated: Use cupsCopyDestInfo and friends instead. [-Wdeprecated-declarations]
  711 |     if ((attr = ppdFindAttr (ppd, "DefaultEncoding", NULL)) == NULL ||
      |                 ~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ivby07lcyrl8qb23yiyws0l9dxbg6386-cups-2.4.11-dev/include/cups/ppd.h:400:26: note: declared here
  400 | extern ppd_attr_t       *ppdFindAttr(ppd_file_t *ppd, const char *name,
      |                          ^~~~~~~~~~~
prnt/hpijs/hpcupsfax.cpp:714:18: warning: ‘void ppdClose(ppd_file_t*)’ is deprecated: Use cupsCopyDestInfo and friends instead. [-Wdeprecated-declarations]
  714 |         ppdClose (ppd);
      |         ~~~~~~~~~^~~~~
/nix/store/ivby07lcyrl8qb23yiyws0l9dxbg6386-cups-2.4.11-dev/include/cups/ppd.h:365:25: note: declared here
  365 | extern void             ppdClose(ppd_file_t *ppd) _CUPS_DEPRECATED_1_6_MSG("Use cupsCopyDestInfo and friends instead.");
      |                         ^~~~~~~~
prnt/hpijs/hpcupsfax.cpp:753:14: warning: ‘void ppdClose(ppd_file_t*)’ is deprecated: Use cupsCopyDestInfo and friends instead. [-Wdeprecated-declarations]
  753 |     ppdClose (ppd);
      |     ~~~~~~~~~^~~~~
/nix/store/ivby07lcyrl8qb23yiyws0l9dxbg6386-cups-2.4.11-dev/include/cups/ppd.h:365:25: note: declared here
  365 | extern void             ppdClose(ppd_file_t *ppd) _CUPS_DEPRECATED_1_6_MSG("Use cupsCopyDestInfo and friends instead.");
      |                         ^~~~~~~~
prnt/hpcups/genPCLm.cpp: In member function ‘void PCLmGenerator::writePDFGrammarPage(int, int, int, colorSpaceDisposition)’:
prnt/hpcups/genPCLm.cpp:901:56: warning: ‘%s’ directive output may be truncated writing up to 511 bytes into a region of size 256 [-Wformat-truncation=]
  901 |                         snprintf(pOutStr,OUT_STR_SIZE,"%s",str); writeStr2OutBuff(pOutStr);
      |                                                        ^~  ~~~
In file included from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/stdio.h:970,
                 from prnt/hpcups/CommonDefinitions.h:36,
                 from prnt/hpcups/genPCLm.cpp:126:
In function ‘int snprintf(char*, size_t, const char*, ...)’,
    inlined from ‘void PCLmGenerator::writePDFGrammarPage(int, int, int, colorSpaceDisposition)’ at prnt/hpcups/genPCLm.cpp:901:12:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:35: note: ‘__builtin_snprintf’ output between 1 and 512 bytes into a destination of size 256
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
prnt/hpcups/genPCLm.cpp: In member function ‘void PCLmGenerator::writePDFGrammarPage(int, int, int, colorSpaceDisposition)’:
prnt/hpcups/genPCLm.cpp:907:56: warning: ‘%s’ directive output may be truncated writing up to 511 bytes into a region of size 256 [-Wformat-truncation=]
  907 |                         snprintf(pOutStr,OUT_STR_SIZE,"%s",str); writeStr2OutBuff(pOutStr);
      |                                                        ^~  ~~~
In function ‘int snprintf(char*, size_t, const char*, ...)’,
    inlined from ‘void PCLmGenerator::writePDFGrammarPage(int, int, int, colorSpaceDisposition)’ at prnt/hpcups/genPCLm.cpp:907:12:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:35: note: ‘__builtin_snprintf’ output between 1 and 512 bytes into a destination of size 256
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
prnt/hpcups/genPCLm.cpp: In member function ‘void PCLmGenerator::writePDFGrammarPage(int, int, int, colorSpaceDisposition)’:
prnt/hpcups/genPCLm.cpp:917:48: warning: ‘%s’ directive output may be truncated writing up to 511 bytes into a region of size 256 [-Wformat-truncation=]
  917 |                 snprintf(pOutStr,OUT_STR_SIZE,"%s",str); writeStr2OutBuff(pOutStr);
      |                                                ^~  ~~~
In function ‘int snprintf(char*, size_t, const char*, ...)’,
    inlined from ‘void PCLmGenerator::writePDFGrammarPage(int, int, int, colorSpaceDisposition)’ at prnt/hpcups/genPCLm.cpp:917:11:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:35: note: ‘__builtin_snprintf’ output between 1 and 512 bytes into a destination of size 256
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
prnt/hpijs/hpcupsfax.cpp: In function ‘int ProcessRasterData(cups_raster_t*, int)’:
prnt/hpijs/hpcupsfax.cpp:234:19: warning: ignoring return value of ‘ssize_t write(int, const void*, size_t)’ declared with attribute ‘warn_unused_result’ [-Wunused-result]
  234 |             write (fdFax, szFileHeader, (p - szFileHeader));
      |             ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
prnt/hpijs/hpcupsfax.cpp:385:15: warning: ignoring return value of ‘ssize_t write(int, const void*, size_t)’ declared with attribute ‘warn_unused_result’ [-Wunused-result]
  385 |         write (fdFax, szPageHeader, (p - szPageHeader));
      |         ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
prnt/hpijs/hpcupsfax.cpp:386:15: warning: ignoring return value of ‘ssize_t write(int, const void*, size_t)’ declared with attribute ‘warn_unused_result’ [-Wunused-result]
  386 |         write (fdFax, pbOutputBuf, dwOutputUsed);
      |         ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
prnt/hpijs/hpcupsfax.cpp:404:11: warning: ignoring return value of ‘ssize_t write(int, const void*, size_t)’ declared with attribute ‘warn_unused_result’ [-Wunused-result]
  404 |     write (fdFax, szFileHeader + 9, 4);
      |     ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
prnt/hpijs/hpcupsfax.cpp: In function ‘int ProcessTiffData(int, int, char*)’:
prnt/hpijs/hpcupsfax.cpp:470:11: warning: ignoring return value of ‘ssize_t write(int, const void*, size_t)’ declared with attribute ‘warn_unused_result’ [-Wunused-result]
  470 |     write (toFD, szFileHeader, (p - szFileHeader));
      |     ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
prnt/hpijs/hpcupsfax.cpp:482:14: warning: ignoring return value of ‘ssize_t write(int, const void*, size_t)’ declared with attribute ‘warn_unused_result’ [-Wunused-result]
  482 |        write (fdTiff, pTmp, len);
      |        ~~~~~~^~~~~~~~~~~~~~~~~~~
prnt/hpijs/hpcupsfax.cpp:507:21: warning: ignoring return value of ‘ssize_t write(int, const void*, size_t)’ declared with attribute ‘warn_unused_result’ [-Wunused-result]
  507 |               write (fdTiff, pTmp, len);
      |               ~~~~~~^~~~~~~~~~~~~~~~~~~
prnt/hpijs/hpcupsfax.cpp:600:11: warning: ignoring return value of ‘ssize_t write(int, const void*, size_t)’ declared with attribute ‘warn_unused_result’ [-Wunused-result]
  600 |     write (toFD, szFileHeader + 9, 4);
      |     ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
prnt/hpijs/hpcupsfax.cpp: In function ‘int send_data_to_stdout(int)’:
prnt/hpijs/hpcupsfax.cpp:636:15: warning: ignoring return value of ‘ssize_t write(int, const void*, size_t)’ declared with attribute ‘warn_unused_result’ [-Wunused-result]
  636 |         write (STDOUT_FILENO, pTmp, len);
      |         ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~
prnt/hpcups/genPCLm.cpp: In member function ‘void PCLmGenerator::writeJobTicket()’:
prnt/hpcups/genPCLm.cpp:1257:64: warning: ‘%s’ directive output may be truncated writing up to 255 bytes into a region of size 233 [-Wformat-truncation=]
 1257 |         snprintf(pOutStr,OUT_STR_SIZE,"%%      job-start-time: %s\n",m_pPCLmSSettings->datetime); writeStr2OutBuff(pOutStr);
      |                                                                ^~
In function ‘int snprintf(char*, size_t, const char*, ...)’,
    inlined from ‘void PCLmGenerator::writeJobTicket()’ at prnt/hpcups/genPCLm.cpp:1257:10:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:35: note: ‘__builtin___snprintf_chk’ output between 25 and 280 bytes into a destination of size 256
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
prnt/hpcups/genPCLm.cpp: In member function ‘void PCLmGenerator::writeJobTicket()’:
prnt/hpcups/genPCLm.cpp:1259:65: warning: ‘%s’ directive output may be truncated writing up to 255 bytes into a region of size 232 [-Wformat-truncation=]
 1259 |         snprintf(pOutStr,OUT_STR_SIZE,"%%      media-size-name: %s\n",currMediaName); writeStr2OutBuff(pOutStr);
      |                                                                 ^~
In function ‘int snprintf(char*, size_t, const char*, ...)’,
    inlined from ‘void PCLmGenerator::writeJobTicket()’ at prnt/hpcups/genPCLm.cpp:1259:10:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:35: note: ‘__builtin___snprintf_chk’ output between 26 and 281 bytes into a destination of size 256
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
prnt/hpcups/genPCLm.cpp: In member function ‘void PCLmGenerator::writeJobTicket()’:
prnt/hpcups/genPCLm.cpp:1260:60: warning: ‘%s’ directive output may be truncated writing up to 255 bytes into a region of size 237 [-Wformat-truncation=]
 1260 |         snprintf(pOutStr,OUT_STR_SIZE,"%%      media-type: %s\n",m_pPCLmSSettings->userMediaType); writeStr2OutBuff(pOutStr);
      |                                                            ^~
In function ‘int snprintf(char*, size_t, const char*, ...)’,
    inlined from ‘void PCLmGenerator::writeJobTicket()’ at prnt/hpcups/genPCLm.cpp:1260:10:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:35: note: ‘__builtin___snprintf_chk’ output between 21 and 276 bytes into a destination of size 256
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
prnt/hpcups/genPCLm.cpp: In member function ‘void PCLmGenerator::writeJobTicket()’:
prnt/hpcups/genPCLm.cpp:1261:62: warning: ‘%s’ directive output may be truncated writing up to 255 bytes into a region of size 235 [-Wformat-truncation=]
 1261 |         snprintf(pOutStr,OUT_STR_SIZE,"%%      media-source: %s\n",inputBin); writeStr2OutBuff(pOutStr);
      |                                                              ^~    ~~~~~~~~
In function ‘int snprintf(char*, size_t, const char*, ...)’,
    inlined from ‘void PCLmGenerator::writeJobTicket()’ at prnt/hpcups/genPCLm.cpp:1261:10:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:35: note: ‘__builtin___snprintf_chk’ output between 23 and 278 bytes into a destination of size 256
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
prnt/hpcups/genPCLm.cpp: In member function ‘void PCLmGenerator::writeJobTicket()’:
prnt/hpcups/genPCLm.cpp:1262:55: warning: ‘%s’ directive output may be truncated writing up to 255 bytes into a region of size 242 [-Wformat-truncation=]
 1262 |         snprintf(pOutStr,OUT_STR_SIZE,"%%      sides: %s\n",duplex); writeStr2OutBuff(pOutStr);
      |                                                       ^~    ~~~~~~
In function ‘int snprintf(char*, size_t, const char*, ...)’,
    inlined from ‘void PCLmGenerator::writeJobTicket()’ at prnt/hpcups/genPCLm.cpp:1262:10:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:35: note: ‘__builtin___snprintf_chk’ output between 16 and 271 bytes into a destination of size 256
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
prnt/hpcups/genPCLm.cpp: In member function ‘void PCLmGenerator::writeJobTicket()’:
prnt/hpcups/genPCLm.cpp:1264:60: warning: ‘%s’ directive output may be truncated writing up to 255 bytes into a region of size 237 [-Wformat-truncation=]
 1264 |         snprintf(pOutStr,OUT_STR_SIZE,"%%      output-bin: %s\n",outputBin); writeStr2OutBuff(pOutStr);
      |                                                            ^~    ~~~~~~~~~
In function ‘int snprintf(char*, size_t, const char*, ...)’,
    inlined from ‘void PCLmGenerator::writeJobTicket()’ at prnt/hpcups/genPCLm.cpp:1264:10:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:35: note: ‘__builtin___snprintf_chk’ output between 21 and 276 bytes into a destination of size 256
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
prnt/hpcups/genPCLm.cpp: In member function ‘void PCLmGenerator::writeJobTicket()’:
prnt/hpcups/genPCLm.cpp:1296:72: warning: ‘%s’ directive output may be truncated writing up to 255 bytes into a region of size 225 [-Wformat-truncation=]
 1296 |         snprintf(pOutStr,OUT_STR_SIZE,"%%      print-rendering-intent: %s\n",colorthemes); writeStr2OutBuff(pOutStr);
      |                                                                        ^~    ~~~~~~~~~~~
In function ‘int snprintf(char*, size_t, const char*, ...)’,
    inlined from ‘void PCLmGenerator::writeJobTicket()’ at prnt/hpcups/genPCLm.cpp:1296:10:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:68:35: note: ‘__builtin___snprintf_chk’ output between 33 and 288 bytes into a destination of size 256
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~

```
Full log: https://gist.github.com/tschan/1fdd9d1eac4f537028dac7c058011c39

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/etc/nix/path/nixpkgs`

## Notify maintainers

@ttuegel

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368824
