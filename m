From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.30 -> 0.1.0
Date: Wed, 28 May 2025 17:04:18 +0000
Message-ID: <410674.c2917030029@nixpkgs.nixlore.dev>
In-Reply-To: <410674@nixpkgs.nixlore.dev>
References: <410674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410674#issuecomment-2917030029
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @siraben, are those haskell build failures on darwin in any way related to this PR?

They were already failing on Darwin. `uutils` is used in `rcodesign`, which is then used in the build closure of those packages.

```
$ PAGER=cat nix why-depends --derivation .#legacyPackages.aarch64-darwin.gleam .#legacyPackages.aarch64-darwin.uutils-coreutils      
/nix/store/6dwhpvjgsl25qrv9zck9vrc95j4a28zf-gleam-1.10.0.drv
└───/nix/store/4jkzj4jfklwb2lfl1w238irh0mzzr8y7-bun-1.2.13.drv
    └───/nix/store/glwn1b3nhpfdyd8f0b1yps4yinkw0q5c-rcodesign-0.29.0.drv
        └───/nix/store/q5q2m7c6vkm4zfp8jv42lrv0jr1ndlmn-uutils-coreutils-0.0.30.drv

$ PAGER=cat nix why-depends --derivation .#legacyPackages.aarch64-darwin.haskell.compiler.ghc947 .#legacyPackages.aarch64-darwin.uutils-coreutils
/nix/store/3a0bg16vi9hj51dlxcfx0l7dizb3nfdn-ghc-9.4.7.drv
└───/nix/store/ws20q2m9jbmw1vylax9mksg70pcb5na6-ghc-9.0.2.drv
    └───/nix/store/5m16l8dc0abzc6rp6zaads08w7wgbdc6-ghc-binary-8.10.7.drv
        └───/nix/store/glwn1b3nhpfdyd8f0b1yps4yinkw0q5c-rcodesign-0.29.0.drv
            └───/nix/store/q5q2m7c6vkm4zfp8jv42lrv0jr1ndlmn-uutils-coreutils-0.0.30.drv
```
