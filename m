From: "Murazaki" <Murazaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darling
Date: Sat, 29 Mar 2025 18:07:07 +0000
Message-ID: <339985.c2763946333@nixpkgs.nixlore.dev>
In-Reply-To: <339985@nixpkgs.nixlore.dev>
References: <339985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339985#issuecomment-2763946333
X-GitHub-Login: Murazaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bump not building
>
> ```
> ninja: build stopped: subcommand failed.
> error: builder for '/nix/store/w61fz2nr3nj5003a1n9n7wfj3n52jlpd-darling-unstable-2024-02-03.drv' failed with exit code 1;
>        last 25 log lines:
>        >  2506 |         uint8_t machOSectsStorage[sizeof(MachOSectionAndSectionClass<P>)*(_machOSectionsCount+2)]; // also room for tentative-defs and absolute symbols
>        >       |                                                                           ^
>        > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:3914:22: warning: variable length arrays in C++ are a Clang extension [-Wvla-cxx-extension]
>        >  3914 |                                                                 char symName[nameLen+2];
>        >       |                                                                              ^~~~~~~~~
>        > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:3683:9: note: in instantiation of member function 'mach_o::relocatable::Parser<arm64>::parseStabs' requested here
>        >  3683 |                 this->parseStabs();
>        >       |                       ^
>        > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:2045:8: note: in instantiation of member function 'mach_o::relocatable::Parser<arm64>::parseDebugInfo' requested here
>        >  2045 |         this->parseDebugInfo();
>        >       |               ^
>        > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:1012:26: note: in instantiation of member function 'mach_o::relocatable::Parser<arm64>::parse' requested here
>        >  1012 |                                                                                                                                 return p.parse(opts);
>        >       |                                                                                                                                          ^
>        > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:8022:48: note: in instantiation of member function 'mach_o::relocatable::Parser<arm64>::parse' requested here
>        >  8022 |                                 return mach_o::relocatable::Parser<arm64>::parse(fileContent, fileLength, path, modTime, ordinal, opts);
>        >       |                                                                            ^
>        > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:3914:22: note: read of non-const variable 'nameLen' is not allowed in a constant expression
>        >  3914 |                                                                 char symName[nameLen+2];
>        >       |                                                                              ^
>        > /build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers/macho_relocatable_file.cpp:3913:13: note: declared here
>        >  3913 |                                                                 int nameLen = colon - symString;
>        >       |                                                                     ^
>        > 42 warnings generated.
>        > ninja: build stopped: subcommand failed.
>        For full logs, run 'nix log /nix/store/w61fz2nr3nj5003a1n9n7wfj3n52jlpd-darling-unstable-2024-02-03.drv'.
> ```
Confirming this bug on nixos-unstable
```
'github:NixOS/nixpkgs/5e5402ecbcb27af32284d4a62553c019a3a49ea6?narHash=sha256-gWd4urRoLRe8GLVC/3rYRae1h%2BxfQzt09xOfb0PaHSk%3D' (2025-03-27)
```
Error line is here :
```
[49/25908] Building CXX object src/external/cctools-port/cctools/ld64/src/CMakeFiles/x86_64-apple-darwin20-ld.dir/ld/OutputFile.cpp.o
FAILED: src/external/cctools-port/cctools/ld64/src/CMakeFiles/x86_64-apple-darwin20-ld.dir/ld/OutputFile.cpp.o 
/nix/store/7bynsnn47njsm7zzyzcng271d3bi8n3l-cc-wrapper-bypass/bin/clang++ -DDARLING -DEMULATED_HOST_CPU_SUBTYPE=3 -DEMULATED_HOST_CPU_TYPE=16777223 -DHAVE_BCMP=1 -DHAVE_BCOPY=1 -DHAVE_BZERO=1 -DHAVE_DLFCN_H=1 -DHAVE_EXECINFO_H=1 -DHAVE_INDEX=1 -DHAVE_INTTYPES_H=1 -DHAVE_MEMORY_H=1 -DHAVE_RINDEX=1 -DHAVE_STDINT_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRINGS_H=1 -DHAVE_STRING_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DPROGRAM_PREFIX=\"x86_64-apple-darwin20-\" -DSTDC_HEADERS=1 -D__DARWIN_UNIX03 -D__STDC_CONSTANT_MACROS=1 -D__STDC_LIMIT_MACROS=1 -Du_short=uint16_t -I/build/source/build/src/include -I/build/source/src/include -I/build/source/src/external/cctools-port/cctools/ld64/src/../../include -I/build/source/src/external/cctools-port/cctools/ld64/src/../../include/foreign -I/build/source/src/external/cctools-port/cctools/ld64/src/ld -I/build/source/src/external/cctools-port/cctools/ld64/src/ld/parsers -I/build/source/src/external/cctools-port/cctools/ld64/src/3rd -I/build/source/src/external/cctools-port/cctools/ld64/src/3rd/BlocksRuntime -I/build/source/src/external/cctools-port/cctools/ld64/src/3rd/include -I/build/source/src/external/cctools-port/cctools/ld64/src/abstraction -I/build/source/src/external/cctools-port/cctools/ld64/src -isystem /nix/store/q87df3dw0x7r1k9gagir9a5sdi3gmw4a-clang-wrapper-19.1.7/resource-root/include -Wno-nullability-completeness -Wno-deprecated-declarations -Wno-availability -Wno-expansion-to-defined -Wno-elaborated-enum-base -Wno-undef-prefix -fblocks -std=c++11 -Wno-long-long -Wno-import -Wno-format -Wno-deprecated -Wno-unused-variable -Wno-unused-private-field -Wno-unused-function -Wno-invalid-offsetof -Wno-int-conversion -Wno-char-subscripts -Wno-shift-negative-value   -U__APPLE__ -MD -MT src/external/cctools-port/cctools/ld64/src/CMakeFiles/x86_64-apple-darwin20-ld.dir/ld/OutputFile.cpp.o -MF src/external/cctools-port/cctools/ld64/src/CMakeFiles/x86_64-apple-darwin20-ld.dir/ld/OutputFile.cpp.o.d -o src/external/cctools-port/cctools/ld64/src/CMakeFiles/x86_64-apple-darwin20-ld.dir/ld/OutputFile.cpp.o -c /build/source/src/external/cctools-port/cctools/ld64/src/ld/OutputFile.cpp
In file included from /build/source/src/external/cctools-port/cctools/ld64/src/ld/OutputFile.cpp:69:
/build/source/src/external/cctools-port/cctools/ld64/src/ld/HeaderAndLoadCommands.hpp:294:26: warning: variable length arrays in C++ are a Clang extension [-Wvla-cxx-extension]
  294 |                                                 char frameworkName[strlen(lastSlash)+20];
      |                                                                    ^~~~~~~~~~~~~~~~~~~~
/build/source/src/external/cctools-port/cctools/ld64/src/ld/HeaderAndLoadCommands.hpp:294:33: note: read of non-constexpr variable 'lastSlash' is not allowed in a constant expression
  294 |                                                 char frameworkName[strlen(lastSlash)+20];
      |                                                                           ^
/build/source/src/external/cctools-port/cctools/ld64/src/ld/HeaderAndLoadCommands.hpp:292:18: note: declared here
  292 |                                         const char* lastSlash = strrchr(dylib->installPath(), '/');
      |                                                     ^
In file included from /build/source/src/external/cctools-port/cctools/ld64/src/ld/OutputFile.cpp:70:
In file included from /build/source/src/external/cctools-port/cctools/ld64/src/ld/LinkEdit.hpp:41:
In file included from /build/source/src/external/cctools-port/cctools/ld64/src/ld/code-sign-blobs/superblob.h:7:
/build/source/src/external/cctools-port/cctools/ld64/src/ld/code-sign-blobs/blob.h:185:60: error: no member named 'clone' in 'Security::BlobCore'

```
error is similar to @lorinder

> hasn't been building for me on nixos for a while at this point. Looking at the build log, I see this error repeatedly:
>
> ```
> In file included from /build/source/src/external/cctools-port/cctools/ld64/src/ld/code-sign-blobs/blob.cpp:29:
> /build/source/src/external/cctools-port/cctools/ld64/src/ld/code-sign-blobs/blob.h:185:60: error: no member named 'clone' in 'Security::BlobCore'
>   185 |         { assert(validateBlob()); return specific(this->BlobCore::clone());     }
>       |                                                         ~~~~~~~~~~^
> 1 error generated.
> ```
