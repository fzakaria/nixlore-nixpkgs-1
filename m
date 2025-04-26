From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnop: init at 0-unstable-2022-09-04
Date: Sat, 26 Apr 2025 10:13:55 +0000
Message-ID: <393017.rc2061251016@nixpkgs.nixlore.dev>
In-Reply-To: <393017.rc2060002540@nixpkgs.nixlore.dev>
References: <393017@nixpkgs.nixlore.dev> <393017.rc2060002540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393017#discussion_r2061251016
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnop/package.nix b/pkgs/by-name/li/libnop/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    Name: libnop
> +    Description: Header-only C++ serialization library
> +    Version: ${finalAttrs.version}
> +    Cflags: -I\$includedir
> +    EOF
> +  '';
> +

Split the package but no I face error as the `$out` is empty. Turns out the `pkg-config` ends up in the `dev`

Is there some stub that should be placed for header only libs in the `out`? As `out` is required output.

```
[nix-shell:~/nixpkgs]$ nix-build -A libnop.dev
this derivation will be built:
  /nix/store/w0xbs6dkahfmnb4d8x8rhyiijbaigwqm-libnop-0-unstable-2022-09-04.drv
building '/nix/store/w0xbs6dkahfmnb4d8x8rhyiijbaigwqm-libnop-0-unstable-2022-09-04.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/xq15n466d9zi8h19wpi6nal1rh7ka3m6-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash
compile test/nop_tests.cpp
compile test/encoding_tests.cpp
compile test/serializer_tests.cpp
compile test/utility_tests.cpp
compile test/variant_tests.cpp
compile test/handle_tests.cpp
compile test/thread_local_tests.cpp
compile test/enum_flags_tests.cpp
compile test/sip_hash_tests.cpp
compile test/interface_tests.cpp
compile test/fungible_tests.cpp
compile test/optional_tests.cpp
compile test/result_tests.cpp
compile test/endian_tests.cpp
compile test/constexpr_tests.cpp
link out/test
compile examples/stream.cpp
link out/stream_example
compile examples/simple_protocol.cpp
link out/simple_protocol_example
compile examples/interface.cpp
link out/interface_example
compile examples/pipe.cpp
link out/pipe_example
compile examples/table.cpp
link out/table_example
compile examples/variant.cpp
link out/variant_example
compile examples/shared.cpp
link out/shared_protocol.so
buildPhase completed in 1 minutes 0 seconds
Running phase: installPhase
Running phase: fixupPhase
Moving /nix/store/aqyp8l6hn1ij2rh0qsa5s6d5ig3l8djm-libnop-0-unstable-2022-09-04/lib/pkgconfig to /nix/store/6s9gj0xx79dyd026lfsyvw350zna0ha9-libnop-0-unstable-2022-09-04-dev/lib/pkgconfig
Removing empty /nix/store/aqyp8l6hn1ij2rh0qsa5s6d5ig3l8djm-libnop-0-unstable-2022-09-04/lib/ and (possibly) its parents
Patching '/nix/store/6s9gj0xx79dyd026lfsyvw350zna0ha9-libnop-0-unstable-2022-09-04-dev/lib/pkgconfig/libnop.pc' includedir to output /nix/store/6s9gj0xx79dyd026lfsyvw350zna0ha9-libnop-0-unstable-2022-09-04-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/6s9gj0xx79dyd026lfsyvw350zna0ha9-libnop-0-unstable-2022-09-04-dev
checking for references to /build/ in /nix/store/6s9gj0xx79dyd026lfsyvw350zna0ha9-libnop-0-unstable-2022-09-04-dev...
patching script interpreter paths in /nix/store/6s9gj0xx79dyd026lfsyvw350zna0ha9-libnop-0-unstable-2022-09-04-dev
stripping (with command strip and flags -S -p) in  /nix/store/6s9gj0xx79dyd026lfsyvw350zna0ha9-libnop-0-unstable-2022-09-04-dev/lib
error: builder for '/nix/store/w0xbs6dkahfmnb4d8x8rhyiijbaigwqm-libnop-0-unstable-2022-09-04.drv' failed to produce output path for output 'out' at '/nix/store/w0xbs6dkahfmnb4d8x8rhyiijbaigwqm-libnop-0-unstable-2022-09-04.drv.chroot/root/nix/store/aqyp8l6hn1ij2rh0qsa5s6d5ig3l8djm-libnop-0-unstable-2022-09-04'
```
