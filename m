From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc for powerpc64 ELFv2 ABI
Date: Thu, 19 Jun 2025 10:28:28 +0000
Message-ID: <416907.c2987574747@nixpkgs.nixlore.dev>
In-Reply-To: <416907@nixpkgs.nixlore.dev>
References: <416907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416907#issuecomment-2987574747
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well rust does have support for an ELFv2 linux target, it is powerpc64-unknown-linux-musl. However then you are using musl as libc.

True, but too many packages are broken with musl, hence I try to stick to glibc. I'd love to use musl, its just quite a lot of effort.

> When you want glibc as libc you can only use ELFv1 (so maybe don't use the gnuabielfv2 target)

Well, as long as I stick to the built-in platforms of rustc. I'm sure llvm can create ELFv2 object code, right?

> However, you can create a custom target file for rust (by copying the definitions from powerpc64-unknown-linux-gnu) and setting "llvm_abiname": "elfv2" to change it to output elfv2 binaries.

I tried that, unfortunately it fails (as in despite the `llvm-abiname` argument, code still gets compiled into object code with ELFv1, thus then failing linking for the rust std lib). Funnily even with `"llvm-abiname": "abielfv199"` it still compiles ELFv1 object code, and fails linking. I looked into the build by virtue of `nix-shell` and our target file is properly passed. It just doesn't respect the `llvm-abiname` field.

I really don't get why it is ignored though, the field declared [here](https://doc.rust-lang.org/beta/nightly-rustc/rustc_target/spec/struct.TargetOptions.html#structfield.llvm_abiname) clearly is passed to llvm in [here](https://github.com/rust-lang/rust/blob/86d0aef80403f095d8bbabf44d9fdecfcd45f076/compiler/rustc_codegen_llvm/src/back/write.rs#L305).

Here is a not-so-minimal repro of what I tried:

```nix
let
  nixpkgs-src = builtins.fetchGit {
    url = "https://github.com/nixos/nixpkgs.git";
    rev = "ee930f9755f58096ac6e8ca94a1887e0534e2d81";
    ref = "nixos-unstable";
  };

  inherit (import nixpkgs-src { }) lib;

  pkgs = import nixpkgs-src {
    systen = "x86_64-linux";
    crossSystem = {
      config = "powerpc64-unknown-linux-gnuabielfv2"; # rustc has no target for linux with ELFv2
      linux-kernel.name = "powerpc64";
      rust.rustcTarget = "powerpc64-unknown-linux-gnuabielfv2";

      # rustc has no target for linux with ELFv2, so we patch it in
      rust.platform =
        let
          targetJson = pkgs.pkgsBuildBuild.runCommandLocal "powerpc64-unknown-linux-gnu-abielfv2.json" { } ''
            RUSTC_BOOTSTRAP=1 ${lib.meta.getExe pkgs.pkgsBuildBuild.rustc} -Z unstable-options \
              --target powerpc64-unknown-linux-gnu --print target-spec-json > $out
          '';
          targetSpec = lib.trivial.importJSON targetJson;
        in
        targetSpec
        // {
          abi = "abielfv2"; # desperation, this should be irrelevant
          llvm-abiname = "abielfv2"; # elfv2 or elfv199 breaks as well
        };
    };

    overlays = [
      (final: prev: {
        ncurses = prev.ncurses.overrideAttrs (old: {
          # TODO investigate why `wcwidth` is implicitly declared despite including `wchar.h`
          env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
        });
      })
    ];
  };
in
pkgs.pkgsBuildHost.rustc
```

Btw, you have a typo, in the JSON file it must be `llvm-abiname`, not `llvm_abiname`, as evidenced by the following warning:

```console
powerpc64-unknown-linux-gnuabielfv2-rustc> warning: target json file contains unused fields: llvm_abiname
```

> Do any of those suggestions solve your issue?

Unfortunately, no. But thank you for the ideas! Side note: [here](https://discourse.nixos.org/t/rust-cross-compiling-no-std-with-custom-target/39236/4 ) is a discourse thread where somebody tries to achieve something similar, used the method you proposed, and it didn't work either.
