From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 1.7.1 -> 1.7.4
Date: Thu, 26 Sep 2024 21:09:37 +0000
Message-ID: <344530.r2332351288@nixpkgs.nixlore.dev>
In-Reply-To: <344530@nixpkgs.nixlore.dev>
References: <344530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344530#pullrequestreview-2332351288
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
