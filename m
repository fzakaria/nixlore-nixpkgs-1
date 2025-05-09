From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnote: 0.11.0 -> 0.12.0
Date: Fri, 09 May 2025 09:46:23 +0000
Message-ID: <398271.c2865897750@nixpkgs.nixlore.dev>
In-Reply-To: <398271@nixpkgs.nixlore.dev>
References: <398271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398271#issuecomment-2865897750
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having issues building this which is probably unrelated to this PR.

Indeed, the staging step works flawlessly for me

but my build failed due to
`meson.build:142:4: ERROR: Dependency lookup for gtk4 with method 'pkgconfig' failed: Invalid version, need 'gtk4' ['>= 4.18'] found '4.16.12'.`

full log:
`
rnote> building '/nix/store/wiv4xnr743hwadvxkz1q7jpjxrh9vdxp-rnote-0.12.0.drv'
rnote> Running phase: unpackPhase
rnote> unpacking source archive /nix/store/5g44n7h4whbsja0qi4cqp51gkv3bk9pp-source
rnote> source root is source
rnote> Executing cargoSetupPostUnpackHook
rnote> Finished cargoSetupPostUnpackHook
rnote> Running phase: patchPhase
rnote> patching script interpreter paths in build-aux
rnote> build-aux/cargo_build.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/bin/python3"
rnote> build-aux/deploy-remote.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash"
rnote> build-aux/dist-vendor.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash"
rnote> build-aux/git-hooks/pre-commit.hook: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/sh"
rnote> build-aux/inno_build.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/bin/python3"
rnote> build-aux/meson_post_install.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/bin/python3"
rnote> Executing cargoSetupPostPatchHook
rnote> Validating consistency between /build/source/Cargo.lock and /build/rnote-0.12.0-vendor/Cargo.lock
rnote> Finished cargoSetupPostPatchHook
rnote> Running phase: updateAutotoolsGnuConfigScriptsPhase
rnote> Running phase: configurePhase
rnote> mesonConfigurePhase flags: --prefix=/nix/store/x06rin2c1srqy7c29hsw4i0fbnp6dv75-rnote-0.12.0 --libdir=/nix/store/x06rin2c1srqy7c29hsw4i0fbnp6dv75-rnote-0.12.0/lib --libexecdir=/nix/store/x06rin2c1srqy7c29hsw4i0fbnp6dv75-rnote-0.12.0/libexec --bindir=/nix/store/x06rin2c1srqy7c29hsw4i0fbnp6dv75-rnote-0.12.0/bin --sbindir=/nix/store/x06rin2c1srqy7c29hsw4i0fbnp6dv75-rnote-0.12.0/sbin --includedir=/nix/store/x06rin2c1srqy7c29hsw4i0fbnp6dv75-rnote-0.12.0/include --mandir=/nix/store/x06rin2c1srqy7c29hsw4i0fbnp6dv75-rnote-0.12.0/share/man --infodir=/nix/store/x06rin2c1srqy7c29hsw4i0fbnp6dv75-rnote-0.12.0/share/info --localedir=/nix/store/x06rin2c1srqy7c29hsw4i0fbnp6dv75-rnote-0.12.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dcli=true
rnote> The Meson build system
rnote> Version: 1.7.2
rnote> Source dir: /build/source
rnote> Build dir: /build/source/build
rnote> Build type: native build
rnote> Project name: rnote
rnote> Project version: 0.12.0
rnote> C++ compiler for the host machine: g++ (gcc 14.2.1 "g++ (GCC) 14.2.1 20250322")
rnote> C++ linker for the host machine: g++ ld.bfd 2.44
rnote> Rust compiler for the host machine: rustc -C linker=gcc (rustc 1.86.0)
rnote> Rust linker for the host machine: rustc -C linker=gcc ld.bfd 2.44
rnote> Host machine cpu family: x86_64
rnote> Host machine cpu: x86_64
rnote> Found pkg-config: YES (/nix/store/nbph466agczbny52jzk143ydcp2x14q4-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
rnote> Run-time dependency glib-2.0 found: YES 2.82.5
rnote> Run-time dependency gio-2.0 found: YES 2.82.5
rnote> Run-time dependency cairo found: YES 1.18.2
rnote> Run-time dependency poppler found: YES 24.02.0
rnote> Program cargo found: YES (/nix/store/dlckx46qiwsi14g0kv51kyh0bhvcni1x-cargo-1.86.0/bin/cargo)
rnote> Program cmake found: YES (/nix/store/np45wjc61sy6d021dnrgyizga8f859k5-cmake-3.31.6/bin/cmake)
rnote> Program glib-compile-resources found: YES (/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/bin/glib-compile-resources)
rnote> Program cargo-nextest found: NO
rnote> Program glib-compile-schemas found: YES (/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/bin/glib-compile-schemas)
rnote> Program desktop-file-validate found: YES (/nix/store/ifwfpfz7859qpszrw94vg7v1cm7x3i57-desktop-file-utils-0.28/bin/desktop-file-validate)
rnote> Program appstreamcli found: YES (/nix/store/apngi1ziwk0ycaa7ac41c36527xqd25z-appstream-1.0.4/bin/appstreamcli)
rnote> Program fc-cache found: YES (/nix/store/2c93al6lm3p5xhnc5dy9jjlz3rwv07p2-fontconfig-2.16.0-bin/bin/fc-cache)
rnote> Program update-mime-database found: YES (/nix/store/am4ypiz0kjj7diynlk56p3gjxjrsyw89-shared-mime-info-2.4/bin/update-mime-database)
rnote> Program build-aux/cargo_build.py found: YES (/build/source/build-aux/cargo_build.py)
rnote> Program build-aux/inno_build.py found: YES (/build/source/build-aux/inno_build.py)
rnote> Run-time dependency appstream found: YES 1.0.4
rnote> Run-time dependency poppler-glib found: YES 24.02.0
rnote> Dependency gtk4 found: NO. Found 4.16.12 but need: '>= 4.18'
rnote> Found CMake: /nix/store/np45wjc61sy6d021dnrgyizga8f859k5-cmake-3.31.6/bin/cmake (3.31.6)
rnote> WARNING: CMake Toolchain: Failed to determine CMake compilers state
rnote> Run-time dependency gtk4 found: NO (tried cmake)
rnote>
rnote> meson.build:142:4: ERROR: Dependency lookup for gtk4 with method 'pkgconfig' failed: Invalid version, need 'gtk4' ['>= 4.18'] found '4.16.12'.
rnote>
rnote> A full log can be found at /build/source/build/meson-logs/meson-log.txt
error: builder for '/nix/store/wiv4xnr743hwadvxkz1q7jpjxrh9vdxp-rnote-0.12.0.drv' failed with exit code 1;
       last 25 log lines:
       > Run-time dependency glib-2.0 found: YES 2.82.5
       > Run-time dependency gio-2.0 found: YES 2.82.5
       > Run-time dependency cairo found: YES 1.18.2
       > Run-time dependency poppler found: YES 24.02.0
       > Program cargo found: YES (/nix/store/dlckx46qiwsi14g0kv51kyh0bhvcni1x-cargo-1.86.0/bin/cargo)
       > Program cmake found: YES (/nix/store/np45wjc61sy6d021dnrgyizga8f859k5-cmake-3.31.6/bin/cmake)
       > Program glib-compile-resources found: YES (/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/bin/glib-compile-resources)
       > Program cargo-nextest found: NO
       > Program glib-compile-schemas found: YES (/nix/store/xiwx6867gn8yzy575hkyszdkmyv2i59r-glib-2.82.5-dev/bin/glib-compile-schemas)
       > Program desktop-file-validate found: YES (/nix/store/ifwfpfz7859qpszrw94vg7v1cm7x3i57-desktop-file-utils-0.28/bin/desktop-file-validate)
       > Program appstreamcli found: YES (/nix/store/apngi1ziwk0ycaa7ac41c36527xqd25z-appstream-1.0.4/bin/appstreamcli)
       > Program fc-cache found: YES (/nix/store/2c93al6lm3p5xhnc5dy9jjlz3rwv07p2-fontconfig-2.16.0-bin/bin/fc-cache)
       > Program update-mime-database found: YES (/nix/store/am4ypiz0kjj7diynlk56p3gjxjrsyw89-shared-mime-info-2.4/bin/update-mime-database)
       > Program build-aux/cargo_build.py found: YES (/build/source/build-aux/cargo_build.py)
       > Program build-aux/inno_build.py found: YES (/build/source/build-aux/inno_build.py)
       > Run-time dependency appstream found: YES 1.0.4
       > Run-time dependency poppler-glib found: YES 24.02.0
       > Dependency gtk4 found: NO. Found 4.16.12 but need: '>= 4.18'
       > Found CMake: /nix/store/np45wjc61sy6d021dnrgyizga8f859k5-cmake-3.31.6/bin/cmake (3.31.6)
       > WARNING: CMake Toolchain: Failed to determine CMake compilers state
       > Run-time dependency gtk4 found: NO (tried cmake)
       >
       > meson.build:142:4: ERROR: Dependency lookup for gtk4 with method 'pkgconfig' failed: Invalid version, need 'gtk4' ['>= 4.18'] found '4.16.12'.
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/wiv4xnr743hwadvxkz1q7jpjxrh9vdxp-rnote-0.12.0.drv'.
`
