From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Sun, 10 Aug 2025 13:59:52 +0000
Message-ID: <422342.c3172653228@nixpkgs.nixlore.dev>
In-Reply-To: <422342@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3172653228
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try to build my project with a patched GHC, as soon as someone tells me how to patch GHC in a way that works for cross-compilation. With the following overlay

```
    self: super: {
      haskell = super.haskell // {
        packages = super.haskell.packages // {
          ${ghcVer} = super.haskell.packages.${ghcVer}.override {
            ghc = super.haskell.compiler.${ghcVer}.overrideAttrs (drv: {
              patches = drv.patches or [] ++ [
                (pkgs.fetchpatch {
                  url = "https://gitlab.haskell.org/ghc/ghc/-/commit/1d99d3e4b52cd71c9a810ab72ca664fbb857b933.patch";
                  hash = "sha256-kN8zWcZihlUYcgxYmAB5140A9dST/+av29qc9XFQvaY=";
                })
              ];
            });
          };
        };
      };
    }
```

I get a failed assertion [here](https://github.com/NixOS/nixpkgs/blob/769dddf469bb386122e53e58e527afebc61ca122/pkgs/development/compilers/ghc/common-hadrian.nix#L331-L332).
