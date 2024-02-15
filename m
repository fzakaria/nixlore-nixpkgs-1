From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Full is broken on macOS
Date: Thu, 15 Feb 2024 22:26:56 +0000
Message-ID: <289113.c1947440282@nixpkgs.nixlore.dev>
In-Reply-To: <289113@nixpkgs.nixlore.dev>
References: <289113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289113#issuecomment-1947440282
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, fair.

https://github.com/NixOS/nixpkgs/blob/c68a9fc85c2cb3a313be6ff40511635544dde8da/pkgs/os-specific/linux/bluez/default.nix#L159-L162

The cpython derivation has code for handling Darwin + X11 support, so I assume that combination *could* work at least.
https://github.com/NixOS/nixpkgs/blob/d3b23688878a7686cfa1227b76ca09284a5bebdf/pkgs/development/interpreters/python/cpython/default.nix#L452-L454

So maybe doing this would be fine?
```nix
    bluezSupport = lib.meta.availableOn stdenv.hostPlatform bluez;
```
