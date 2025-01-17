From: "SamuelH98" <SamuelH98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darling
Date: Fri, 17 Jan 2025 18:25:04 +0000
Message-ID: <339985.c2598950600@nixpkgs.nixlore.dev>
In-Reply-To: <339985@nixpkgs.nixlore.dev>
References: <339985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339985#issuecomment-2598950600
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bump not building
```
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/w61fz2nr3nj5003a1n9n7wfj3n52jlpd-darling-unstable-2024-02-03.drv' failed with exit code 1;
       last 25 log lines:
       >  2506 |         uint8_t machOSectsStorage[sizeof(MachOSectionAndSectionClass<P>)*(_machOSectionsCount+2)]; // also room for tentative-defs and absolute symbols
       >       |                                                                           ^
       > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:3914:22: warning: variable length arrays in C++ are a Clang extension [-Wvla-cxx-extension]
       >  3914 |                                                                 char symName[nameLen+2];
       >       |                                                                              ^~~~~~~~~
       > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:3683:9: note: in instantiation of member function 'mach_o::relocatable::Parser<arm64>::parseStabs' requested here
       >  3683 |                 this->parseStabs();
       >       |                       ^
       > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:2045:8: note: in instantiation of member function 'mach_o::relocatable::Parser<arm64>::parseDebugInfo' requested here
       >  2045 |         this->parseDebugInfo();
       >       |               ^
       > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:1012:26: note: in instantiation of member function 'mach_o::relocatable::Parser<arm64>::parse' requested here
       >  1012 |                                                                                                                                 return p.parse(opts);
       >       |                                                                                                                                          ^
       > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:8022:48: note: in instantiation of member function 'mach_o::relocatable::Parser<arm64>::parse' requested here
       >  8022 |                                 return mach_o::relocatable::Parser<arm64>::parse(fileContent, fileLength, path, modTime, ordinal, opts);
       >       |                                                                            ^
       > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:3914:22: note: read of non-const variable 'nameLen' is not allowed in a constant expression
       >  3914 |                                                                 char symName[nameLen+2];
       >       |                                                                              ^
       > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:3913:13: note: declared here
       >  3913 |                                                                 int nameLen = colon - symString;
       >       |                                                                     ^
       > 42 warnings generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/w61fz2nr3nj5003a1n9n7wfj3n52jlpd-darling-unstable-2024-02-03.drv'.
```
