From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Sat, 08 Jun 2024 20:09:28 +0000
Message-ID: <317900.c2156167569@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#issuecomment-2156167569
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, complaining about `codesign` not found. I see [this](https://discourse.nixos.org/t/codesigning-on-darwin/16618/4) which might help? (Do I just need the `darwin.cctools` in the build inputs maybe?) Edit: nope, still can't find `codesign`
```bash
nix run --impure --expr 'with import ./. {}; ((julia_19.withPackages) ["Plots"])'
error: builder for '/nix/store/8ylhk87si5d38ywjvs6lr60kls9yvspd-julia-1.9.4.drv' failed with exit code 2;
       last 25 log lines:
       > rm -f /nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/share/julia/stdlib/v`cut -d. -f1-2 < /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/VERSION`/*/source-extracted
       > rm -f /nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/share/julia/stdlib/v`cut -d. -f1-2 < /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/VERSION`/*/build-configured
       > rm -f /nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/share/julia/stdlib/v`cut -d. -f1-2 < /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/VERSION`/*/build-compiled
       > rm -f /nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/share/julia/stdlib/v`cut -d. -f1-2 < /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/VERSION`/*/build-checked
       > # Copy in beautiful new man page
       > /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/contrib/install.sh 644 /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/usr/share/man/man1/julia.1 /nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/share/man/man1/
       > # Copy .desktop file
       > mkdir -p /nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/share/applications/
       > /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/contrib/install.sh 644 /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/contrib/julia.desktop /nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/share/applications/
       > # Install appdata file
       > mkdir -p /nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/share/appdata/
       > /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/contrib/install.sh 644 /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/contrib/julia.appdata.xml /nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/share/appdata/
       > # Update RPATH entries and JL_SYSTEM_IMAGE_PATH if ../lib/julia != ../lib/julia
       > # Set rpath for libjulia-internal, which is moving from `../lib` to `../lib/julia`.
       > install_name_tool -add_rpath @loader_path/../ /nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/lib/julia/libjulia-internal.dylib
       > install_name_tool -add_rpath @loader_path/../ /nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/lib/julia/libjulia-codegen.dylib
       > # Fix rpaths for dependencies. This should be fixed in BinaryBuilder later.
       > # Next, overwrite relative path to libjulia-internal in our loader if $(LOADER_BUILD_DEP_LIBS) != $(LOADER_INSTALL_DEP_LIBS)
       > MSYS2_ARG_CONV_EXCL='*' /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/usr/tools/stringreplace $(strings -t x - '/nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/lib/libjulia.1.9.dylib' | grep "libgcc_s.1.1.dylib:libopenlibm.dylib:@:@libjulia-internal.1.dylib:@libjulia-codegen.1.dylib:$" | awk '{print $1;}') "julia/libgcc_s.1.1.dylib:julia/libopenlibm.dylib:@:@julia/libjulia-internal.1.dylib:@julia/libjulia-codegen.1.dylib:" 255 "/nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/lib/libjulia.1.9.dylib"
       > # Codesign the libjulia we just modified
       > /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/contrib/codesign.sh "" "/nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/lib/libjulia.1.9.dylib"
       > Codesigning with identity -
       > Codesigning /nix/store/8h471gz5hs1nb6b59xshhh8glnv5bmc5-julia-1.9.4/lib/libjulia.1.9.dylib...
       > /private/tmp/nix-build-julia-1.9.4.drv-0/julia-1.9.4/contrib/codesign.sh: line 37: codesign: command not found
       > make: *** [Makefile:292: install] Error 127
       For full logs, run 'nix log /nix/store/8ylhk87si5d38ywjvs6lr60kls9yvspd-julia-1.9.4.drv'.
error: 1 dependencies of derivation '/nix/store/30axaibgd30qfayr6lf49w76and80kwf-julia-package-closure.yml.drv' failed to build
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'julia-1.9.4-env'
         whose name attribute is located at /Users/mcranmer/PermaDocuments/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'artifactsNix' of derivation 'julia-1.9.4-env'
         at /Users/mcranmer/PermaDocuments/nixpkgs/pkgs/development/julia-modules/default.nix:181:11:
          180|   inherit minimalRegistry;
          181|   inherit artifactsNix;
             |           ^
          182|   inherit overridesJson;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: 1 dependencies of derivation '/nix/store/m77rmbc2ahpzv7d25mq8f9fxpnxjcgm5-julia-sources.nix.drv' failed to build
```
---

Unrelated: do you have any tips for building where one left off? Otherwise it takes 10 minutes each time I try.
