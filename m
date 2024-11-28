From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 1.7.4 -> 1.7.5
Date: Thu, 28 Nov 2024 02:34:58 +0000
Message-ID: <359505.r2466221440@nixpkgs.nixlore.dev>
In-Reply-To: <359505@nixpkgs.nixlore.dev>
References: <359505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359505#pullrequestreview-2466221440
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rebuilt `uv` on nixos-unstable
```nix
let
  overlay = final: _: { maturin = final.callPackage ./pkgs/by-name/ma/maturin/package.nix { }; };
  pkgs = import <nixpkgs> {
    system = builtins.currentSystem;
    config = { };
    overlays = [ overlay ];
  };
in
  pkgs.uv
```

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
