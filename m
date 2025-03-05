From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hello-world-rust-wasm32-unknown-none: rustc fails to build hello-world for `pkgsCross.wasm32-unknown-none` with `x86_64-linux` build machine
Date: Wed, 05 Mar 2025 19:34:40 +0000
Message-ID: <380389.c2701885690@nixpkgs.nixlore.dev>
In-Reply-To: <380389@nixpkgs.nixlore.dev>
References: <380389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380389#issuecomment-2701885690
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a little further with an overlay:

```nix
final: prev: {
  pkgsCross = prev.pkgsCross // {
    wasm32-unknown-none = prev.pkgsCross.wasm32-unknown-none // {
      buildPackages = prev.pkgsCross.wasm32-unknown-none.buildPackages // {
        rustc = prev.pkgsCross.wasm32-unknown-none.buildPackages.rustc.override {
          rustc-unwrapped = prev.pkgsCross.wasm32-unknown-none.buildPackages.rustc.unwrapped.overrideAttrs (_: {
            LD_LIBRARY_PATH = "${final.llvmPackages.libunwind}/lib";
          });

          sysroot = prev.buildEnv {
            name = "rustc-sysroot";
            paths = [ final.llvmPackages.libunwind ];
          };
        };

        cargo = prev.pkgsCross.wasm32-unknown-none.buildPackages.cargo.override {
          inherit (final.pkgsCross.wasm32-unknown-none.buildPackages) rustc;
        };
      };

      rustPlatform = prev.pkgsCross.wasm32-unknown-none.makeRustPlatform {
        inherit (final.pkgsCross.wasm32-unknown-none.buildPackages) cargo rustc;
      };
    };
  };
}
```

`rustc` builds, but the package fails to build.

```
Executing cargoBuildHook
cargoBuildHook flags: -j 10 --target wasm32-unknown-unknown --offline --profile release
   Compiling ...
error[E0463]: can't find crate for `core`
  |
  = note: the `wasm32-unknown-unknown` target may not be installed
  = help: consider downloading the target with `rustup target add wasm32-unknown-unknown`
For more information about this error, try `rustc --explain E0463`.
``` 

Same issue with the `wasi32` platform too.
