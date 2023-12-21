From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add mingw32 support
Date: Thu, 21 Dec 2023 16:42:01 +0000
Message-ID: <273663.rc1434291953@nixpkgs.nixlore.dev>
In-Reply-To: <273663.rc1431968271@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev> <273663.rc1431968271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663#discussion_r1434291953
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -69,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    depsBuildBuild = [
>      pkg-config
> -  ];
> +  ] ++ lib.optionals (stdenv.hostPlatform.isMinGW) [ cmake ];

Here is the full log. Not sure why some characters look weird.
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/hwn45vmbgl2sir2p7ajd4i9knhkw6mil-harfbuzz-7.3.0.tar.xz
source root is harfbuzz-7.3.0
setting SOURCE_DATE_EPOCH to timestamp 1683667985 of file harfbuzz-7.3.0/docs/html/working-with-harfbuzz-clusters.html
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
patching script interpreter paths in src/check-c-linkage-decls.py src/check-externs.py src/check-header-guards.py src/check-includes.py src/check-libstdc++.py src/check-static-inits.py src/check-symbols.py src/fix_get_types.py src/gen-arabic-joining-list.py src/gen-arabic-table.py src/gen-def.py src/gen-emoji-table.py src/gen-harfbuzzcc.py src/gen-hb-version.py src/gen-indic-table.py src/gen-os2-unicode-ranges.py src/gen-ragel-artifacts.py src/gen-tag-table.py src/gen-ucd-table.py src/gen-use-table.py src/gen-vowel-constraints.py test
src/check-c-linkage-decls.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/check-externs.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/check-header-guards.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/check-includes.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/check-libstdc++.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/check-static-inits.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/check-symbols.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/fix_get_types.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-arabic-joining-list.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-arabic-table.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-def.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-emoji-table.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-harfbuzzcc.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-hb-version.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-indic-table.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-os2-unicode-ranges.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-ragel-artifacts.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-tag-table.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-ucd-table.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-use-table.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
src/gen-vowel-constraints.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/subset/run-repack-tests.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/subset/run-tests.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/fuzzing/run-shape-fuzzer-tests.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/fuzzing/run-subset-fuzzer-tests.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/fuzzing/run-draw-fuzzer-tests.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/shape/record-test.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
test/shape/hb-diff: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/shape/hb-diff-stat: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/shape/hb-diff-colorize: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/shape/hb-unicode-encode: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/shape/run-tests.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/shape/hb-unicode-decode: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/shape/data/aots/update.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/shape/data/text-rendering-tests/update.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/shape/hb-diff-filter-failures: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
test/shape/hb-unicode-prettyname: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3"
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/g9rp9i1fpxp89s9324a2j38fmzcxbp6s-harfbuzz-i686-w64-mingw32-7.3.0 --libdir=/nix/store/g9rp9i1fpxp89s9324a2j38fmzcxbp6s-harfbuzz-i686-w64-mingw32-7.3.0/lib --libexecdir=/nix/store/g9rp9i1fpxp89s9324a2j38fmzcxbp6s-harfbuzz-i686-w64-mingw32-7.3.0/libexec --bindir=/nix/store/l4qv5ss554zyislxa0fg13r6qrb6f9ps-harfbuzz-i686-w64-mingw32-7.3.0-dev/bin --sbindir=/nix/store/l4qv5ss554zyislxa0fg13r6qrb6f9ps-harfbuzz-i686-w64-mingw32-7.3.0-dev/sbin --includedir=/nix/store/l4qv5ss554zyislxa0fg13r6qrb6f9ps-harfbuzz-i686-w64-mingw32-7.3.0-dev/include --mandir=/nix/store/l4qv5ss554zyislxa0fg13r6qrb6f9ps-harfbuzz-i686-w64-mingw32-7.3.0-dev/share/man --infodir=/nix/store/l4qv5ss554zyislxa0fg13r6qrb6f9ps-harfbuzz-i686-w64-mingw32-7.3.0-dev/share/info --localedir=/nix/store/g9rp9i1fpxp89s9324a2j38fmzcxbp6s-harfbuzz-i686-w64-mingw32-7.3.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain --cross-file=/nix/store/prcgzd6gqj5bahkpkv7ywjgpny8ypg2z-cross-file.conf -Dcairo=disabled -Dchafa=disabled -Dcoretext=disabled -Dgraphite=disabled -Dicu=disabled -Dintrospection=disabled
[1mThe Meson build system[0m
Version: 1.2.3
Source dir: [1m/build/harfbuzz-7.3.0[0m
Build dir: [1m/build/harfbuzz-7.3.0/build[0m
Build type: [1mcross build[0m
Project name: [1mharfbuzz[0m
Project version: [1m7.3.0[0m
C compiler for the host machine: [1mi686-w64-mingw32-gcc[0m (gcc 12.3.0 "i686-w64-mingw32-gcc (GCC) 12.3.0")
C linker for the host machine: [1mi686-w64-mingw32-gcc[0m ld.bfd 2.40
C++ compiler for the host machine: [1mi686-w64-mingw32-g++[0m (gcc 12.3.0 "i686-w64-mingw32-g++ (GCC) 12.3.0")
C++ linker for the host machine: [1mi686-w64-mingw32-g++[0m ld.bfd 2.40
Compiler for language [1mc[0m for the build machine not found.
Compiler for language [1mcpp[0m for the build machine not found.
Build machine cpu family: [1mx86_64[0m
Build machine cpu: [1mx86_64[0m
Host machine cpu family: [1mx86[0m
Host machine cpu: [1mi686[0m
Target machine cpu family: [1mx86[0m
Target machine cpu: [1mi686[0m
Compiler for C++ supports link arguments -Bsymbolic-functions: [1;32mYES[0m 
Compiler for C++ supports arguments -fno-exceptions: [1;32mYES[0m 
Compiler for C++ supports arguments -fno-rtti: [1;32mYES[0m 
Compiler for C++ supports arguments -fno-threadsafe-statics: [1;32mYES[0m 
Compiler for C++ supports arguments -fvisibility-inlines-hidden: [1;32mYES[0m 
Compiler for C++ supports arguments -Wa,-mbig-obj: [1;32mYES[0m 
Library [1mm[0m found: [1;32mYES[0m
Found pkg-config: [1m/nix/store/gblj7xj9g8j4fma1y7vi4n9dx5q830m8-i686-w64-mingw32-pkg-config-wrapper-0.29.2/bin/i686-w64-mingw32-pkg-config[0m (0.29.2)
Run-time dependency [1mfreetype2[0m found: [1;32mYES[0m [36m26.1.20[0m
Found CMake: [1;31mNO[0m
Run-time dependency [1mglib-2.0[0m found: [1;31mNO[0m (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency [1mglib-2.0[0m

meson.build:114:11: [1;31mERROR:[0m Automatic wrap-based subproject downloading is disabled

A full log can be found at [1m/build/harfbuzz-7.3.0/build/meson-logs/meson-log.txt[0m

```
