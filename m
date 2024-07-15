From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 1.6.0 -> 1.7.0
Date: Mon, 15 Jul 2024 19:56:46 +0000
Message-ID: <327429.c2229274090@nixpkgs.nixlore.dev>
In-Reply-To: <327429@nixpkgs.nixlore.dev>
References: <327429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327429#issuecomment-2229274090
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilt `uv` on nixos-unstable with the following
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
`passthru.tests.pyo3` also builds
