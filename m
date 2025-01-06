From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskell.compiler.ghc{8107,902,92*,94*} on *-darwin
Date: Mon, 06 Jan 2025 12:26:53 +0000
Message-ID: <367686.c2573011584@nixpkgs.nixlore.dev>
In-Reply-To: <367686@nixpkgs.nixlore.dev>
References: <367686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367686#issuecomment-2573011584
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone has a working example of overlay to work around this one? My attempt seem to be nullified somewhere:

Borked attempt
```nix
  pkgs = import nixpkgs {
    inherit system;
    config.allowUnfree = true;
    overlays = [
      (final: prev: {
        haskell = prev.haskell // {
          compiler = prev.haskell.compiler // rec {
            ghc928 = prev.haskell.compiler.ghc928.override {
              useLLVM = true;
              llvmPackages = final.llvmPackages_17;
              buildTargetLlvmPackages = final.pkgsBuildTarget.llvmPackages_17;
            };
            ghc92 = ghc928;
          };
        };
      })
    ];
  };
```
