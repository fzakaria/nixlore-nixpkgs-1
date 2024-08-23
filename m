From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 1.7.0 -> 1.7.1
Date: Fri, 23 Aug 2024 22:45:03 +0000
Message-ID: <336862.r2258192576@nixpkgs.nixlore.dev>
In-Reply-To: <336862@nixpkgs.nixlore.dev>
References: <336862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336862#pullrequestreview-2258192576
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rebuilt `uv` on nixos-unstable with the following -- per the [last update](https://github.com/NixOS/nixpkgs/pull/327429#issuecomment-2229274090). Thanks!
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
