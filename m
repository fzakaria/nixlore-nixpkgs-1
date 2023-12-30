From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-23.05 iteration 11 - 2023-12-13
Date: Sat, 30 Dec 2023 07:12:11 +0000
Message-ID: <273936.c1872471165@nixpkgs.nixlore.dev>
In-Reply-To: <273936@nixpkgs.nixlore.dev>
References: <273936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273936#issuecomment-1872471165
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `cachix` blocked due to a test in lzma-conduit package (repeatably).  https://hydra.nixos.org/build/244967950/nixlog/1/tail

  `haskellPackages.lzma-conduit` is fine, though.  The difference comes from
  ```
    cachix = haskell.lib.justStaticExecutables haskell.packages.ghc94.cachix;
  ```
  cachix is a channel blocker.  Maintainer: @domenkozar ; cross-ref:
  https://github.com/alphaHeavy/lzma-conduit/issues/25
  
  EDIT: ah well, I did repeat the failure locally, but after some attempts Hydra did succeed, so I guess we'll just ignore this, on 23.05 at least.
