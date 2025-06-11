From: "janvogt" <janvogt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.*.ghcWithPackages: Fix on darwin
Date: Wed, 11 Jun 2025 20:06:56 +0000
Message-ID: <415434.c2964010875@nixpkgs.nixlore.dev>
In-Reply-To: <415434@nixpkgs.nixlore.dev>
References: <415434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415434#issuecomment-2964010875
X-GitHub-Login: janvogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me starting a shell with a ghcWithPackages on aarch64-darwin works:

```
> nix develop --override-input nixpkgs github:9999years/nixpkgs/fix-ghc-with-packages
warning: not writing modified lock file of flake 'path:/Users/jan/devel/repro/ghc-with-packages-aarch64-darwin-broken':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/3e3afe5174c561dee0df6f2c2b2236990146329f?narHash=sha256-frdhQvPbmDYaScPFiCnfdh3B/Vh81Uuoo0w5TkWmmjU%3D' (2025-06-07)
  → 'github:9999years/nixpkgs/030221d20f944ec7b96787869d04a4c423706e48?narHash=sha256-Ddrk8Mv0Me76thgvnOjrTYYwAfF%2BxwOoVSRTfzR0tLI%3D' (2025-06-10)
Welcome to the development shell!
bash-5.2$ 
bash-5.2$ ghc --interactive
GHCi, version 9.8.4: https://www.haskell.org/ghc/  :? for help
ghci> import Lens.Micro
ghci> (1,2) ^. _2
2
ghci> :q
Leaving GHCi.
bash-5.2$ 
```
