From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hello-world-rust-wasm32-unknown-none: rustc fails to build hello-world for `pkgsCross.wasm32-unknown-none` with `x86_64-linux` build machine
Date: Thu, 06 Mar 2025 00:47:19 +0000
Message-ID: <380389.c2702433309@nixpkgs.nixlore.dev>
In-Reply-To: <380389@nixpkgs.nixlore.dev>
References: <380389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380389#issuecomment-2702433309
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sure there's a nicer way to do this, but this builds at least.

```nix
final: prev: {
  pkgsCross = prev.pkgsCross // {
    wasm32-unknown-none = prev.pkgsCross.wasm32-unknown-none // {
      buildPackages = prev.pkgsCross.wasm32-unknown-none.buildPackages // {
        rustc = prev.pkgsCross.wasm32-unknown-none.buildPackages.rustc.override {
          rustc-unwrapped = prev.pkgsCross.wasm32-unknown-none.buildPackages.rustc.unwrapped.overrideAttrs (old: {
            LD_LIBRARY_PATH = "${final.llvmPackages.libunwind}/lib";
          });

          sysroot = prev.buildEnv {
            name = "rustc-sysroot";
            paths = [
              final.pkgsCross.wasm32-unknown-none.buildPackages.rustc.unwrapped
              final.llvmPackages.libunwind
            ];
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

Then switch to `lld` for the package linker: 

`CARGO_TARGET_WASM32_UNKNOWN_UNKNOWN_LINKER = "${lld}/bin/lld";`
