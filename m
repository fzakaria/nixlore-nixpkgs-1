From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comaps: init at 2025.08.13-8
Date: Sun, 17 Aug 2025 05:46:13 +0000
Message-ID: <419820.c3194149490@nixpkgs.nixlore.dev>
In-Reply-To: <419820@nixpkgs.nixlore.dev>
References: <419820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419820#issuecomment-3194149490
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'm getting a new issue now:
```
comaps> -- Configuring done (18.1s)
comaps> -- Generating done (0.4s)
comaps> -- Build files have been written to: /build/source/out/release
comaps> [ 50%] Building CXX object base/CMakeFiles/base.dir/fast_math.cpp.o
comaps> [ 50%] Building CXX object base/CMakeFiles/base.dir/Unity/unity_1_cxx.cxx.o
comaps> [ 50%] Building CXX object base/CMakeFiles/base.dir/Unity/unity_0_cxx.cxx.o
comaps> [ 50%] Building CXX object 3party/gflags/CMakeFiles/gflags_nothreads_static.dir/Unity/unity_0_cxx.cxx.o
comaps> [ 50%] Linking CXX static library libgflags_nothreads.a
comaps> qcs: invalid option -- 'g'
comaps> Usage: /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ar [emulation options] [-]{dmpqrstx}[abcDfilMNoOPsSTuvV] [--plugin <name>] [member-name] [count] archive-file file...
comaps>        /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ar -M [<mri-script]
comaps>  commands:
comaps>   d            - delete file(s) from the archive
comaps>   m[ab]        - move file(s) in the archive
comaps>   p            - print file(s) found in the archive
comaps>   q[f]         - quick append file(s) to the archive
comaps>   r[ab][f][u]  - replace existing or insert new file(s) into the archive
comaps>   s            - act as ranlib
comaps>   t[O][v]      - display contents of the archive
comaps>   x[o]         - extract file(s) from the archive
comaps>  command specific modifiers:
comaps>   [a]          - put file(s) after [member-name]
comaps>   [b]          - put file(s) before [member-name] (same as [i])
comaps>   [D]          - use zero for timestamps and uids/gids (default)
comaps>   [U]          - use actual timestamps and uids/gids
comaps>   [N]          - use instance [count] of name
comaps>   [f]          - truncate inserted file names
comaps>   [P]          - use full path names when matching
comaps>   [o]          - preserve original dates
comaps>   [O]          - display offsets of files in the archive
comaps>   [u]          - only replace files that are newer than current archive contents
comaps>  generic modifiers:
comaps>   [c]          - do not warn if the library had to be created
comaps>   [s]          - create an archive index (cf. ranlib)
comaps>   [l <text> ]  - specify the dependencies of this library
comaps>   [S]          - do not build a symbol table
comaps>   [T]          - deprecated, use --thin instead
comaps>   [v]          - be verbose
comaps>   [V]          - display the version number
comaps>   @<file>      - read options from <file>
comaps>   --target=BFDNAME - specify the target object format as BFDNAME
comaps>   --output=DIRNAME - specify the output directory for extraction operations
comaps>   --record-libdeps=<text> - specify the dependencies of this library
comaps>   --thin       - make a thin archive
comaps>  optional:
comaps>   --plugin <p> - load the specified plugin
comaps>  emulation options:
comaps>   No emulation specific options
comaps> /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ar: supported targets: elf64-x86-64 elf32-i386 elf32-iamcu elf32-x86-64 pei-i386 pe-x86-64 pei-x86-64 elf64-little elf64-big elf32-little elf32-big srec symbolsrec verilog tekhex binary ihex plugin
comaps> make[3]: *** [3party/gflags/CMakeFiles/gflags_nothreads_static.dir/build.make:101: 3party/gflags/libgflags_nothreads.a] Error 1
comaps> make[2]: *** [CMakeFiles/Makefile2:2042: 3party/gflags/CMakeFiles/gflags_nothreads_static.dir/all] Error 2
comaps> make[2]: *** Waiting for unfinished jobs....
comaps> [ 50%] Linking CXX static library libbase.a
comaps> qcs: invalid option -- 'e'
comaps> Usage: /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ar [emulation options] [-]{dmpqrstx}[abcDfilMNoOPsSTuvV] [--plugin <name>] [member-name] [count] archive-file file...
comaps>        /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ar -M [<mri-script]
comaps>  commands:
comaps>   d            - delete file(s) from the archive
comaps>   m[ab]        - move file(s) in the archive
comaps>   p            - print file(s) found in the archive
comaps>   q[f]         - quick append file(s) to the archive
comaps>   r[ab][f][u]  - replace existing or insert new file(s) into the archive
comaps>   s            - act as ranlib
comaps>   t[O][v]      - display contents of the archive
comaps>   x[o]         - extract file(s) from the archive
comaps>  command specific modifiers:
comaps>   [a]          - put file(s) after [member-name]
comaps>   [b]          - put file(s) before [member-name] (same as [i])
comaps>   [D]          - use zero for timestamps and uids/gids (default)
comaps>   [U]          - use actual timestamps and uids/gids
comaps>   [N]          - use instance [count] of name
comaps>   [f]          - truncate inserted file names
comaps>   [P]          - use full path names when matching
comaps>   [o]          - preserve original dates
comaps>   [O]          - display offsets of files in the archive
comaps>   [u]          - only replace files that are newer than current archive contents
comaps>  generic modifiers:
comaps>   [c]          - do not warn if the library had to be created
comaps>   [s]          - create an archive index (cf. ranlib)
comaps>   [l <text> ]  - specify the dependencies of this library
comaps>   [S]          - do not build a symbol table
comaps>   [T]          - deprecated, use --thin instead
comaps>   [v]          - be verbose
comaps>   [V]          - display the version number
comaps>   @<file>      - read options from <file>
comaps>   --target=BFDNAME - specify the target object format as BFDNAME
comaps>   --output=DIRNAME - specify the output directory for extraction operations
comaps>   --record-libdeps=<text> - specify the dependencies of this library
comaps>   --thin       - make a thin archive
comaps>  optional:
comaps>   --plugin <p> - load the specified plugin
comaps>  emulation options:
comaps>   No emulation specific options
comaps> /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ar: supported targets: elf64-x86-64 elf32-i386 elf32-iamcu elf32-x86-64 pei-i386 pe-x86-64 pei-x86-64 elf64-little elf64-big elf32-little elf32-big srec symbolsrec verilog tekhex binary ihex plugin
comaps> make[3]: *** [base/CMakeFiles/base.dir/build.make:133: base/libbase.a] Error 1
comaps> make[2]: *** [CMakeFiles/Makefile2:2522: base/CMakeFiles/base.dir/all] Error 2
comaps> make[1]: *** [CMakeFiles/Makefile2:6245: skin_generator/CMakeFiles/skin_generator_tool.dir/rule] Error 2
comaps> make: *** [Makefile:1385: skin_generator_tool] Error 2
```
New issue after skipping all the downloads:
```
comaps> FAILED: 3party/bsdiff-courgette/libbsdiff.a
comaps> : && /nix/store/dx4bdrs7mq3jfviqhszrc7l35ps9kg64-cmake-3.31.7/bin/cmake -E rm -f 3party/bsdiff-courgette/libbsdiff.a && /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ar --plugin  qcs 3party/bsdiff-courgette/libbsdiff.a 3party/bsdiff-courgette/CMakeFiles/bsdiff.dir/Unity/unity_0_cxx.cxx.o && /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ranlib --plugin  3party/bsdiff-courgette/libbsdiff.a && :
comaps> qcs: invalid option -- '3'
comaps> Usage: /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ar [emulation options] [-]{dmpqrstx}[abcDfilMNoOPsSTuvV] [--plugin <name>] [member-name] [count] archive-file file...
comaps>        /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ar -M [<mri-script]
comaps>  commands:
comaps>   d            - delete file(s) from the archive
comaps>   m[ab]        - move file(s) in the archive
comaps>   p            - print file(s) found in the archive
comaps>   q[f]         - quick append file(s) to the archive
comaps>   r[ab][f][u]  - replace existing or insert new file(s) into the archive
comaps>   s            - act as ranlib
comaps>   t[O][v]      - display contents of the archive
comaps>   x[o]         - extract file(s) from the archive
comaps>  command specific modifiers:
comaps>   [a]          - put file(s) after [member-name]
comaps>   [b]          - put file(s) before [member-name] (same as [i])
comaps>   [D]          - use zero for timestamps and uids/gids (default)
comaps>   [U]          - use actual timestamps and uids/gids
comaps>   [N]          - use instance [count] of name
comaps>   [f]          - truncate inserted file names
comaps>   [P]          - use full path names when matching
comaps>   [o]          - preserve original dates
comaps>   [O]          - display offsets of files in the archive
comaps>   [u]          - only replace files that are newer than current archive contents
comaps>  generic modifiers:
comaps>   [c]          - do not warn if the library had to be created
comaps>   [s]          - create an archive index (cf. ranlib)
comaps>   [l <text> ]  - specify the dependencies of this library
comaps>   [S]          - do not build a symbol table
comaps>   [T]          - deprecated, use --thin instead
comaps>   [v]          - be verbose
comaps>   [V]          - display the version number
comaps>   @<file>      - read options from <file>
comaps>   --target=BFDNAME - specify the target object format as BFDNAME
comaps>   --output=DIRNAME - specify the output directory for extraction operations
comaps>   --record-libdeps=<text> - specify the dependencies of this library
comaps>   --thin       - make a thin archive
comaps>  optional:
comaps>   --plugin <p> - load the specified plugin
comaps>  emulation options:
comaps>   No emulation specific options
comaps> /nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/ar: supported targets: elf64-x86-64 elf32-i386 elf32-iamcu elf32-x86-64 pei-i386 pe-x86-64 pei-x86-64 elf64-little elf64-big elf32-little elf32-big srec symbolsrec verilog tekhex binary ihex plugin
```
