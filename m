From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pict-rs_0_3: drop
Date: Wed, 21 Aug 2024 19:03:42 +0000
Message-ID: <336077.c2302782856@nixpkgs.nixlore.dev>
In-Reply-To: <336077@nixpkgs.nixlore.dev>
References: <336077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336077#issuecomment-2302782856
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I’m back (after some issue pushing the build on the server). So, using
```nix
services.pict-rs.package = (import (pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "9b19f5e77dd906cb52dade0b7bd280339d2a1f3d";
    sha256 = "sha256-rCIsyE80jgiOU78gCWN3A0wE0tR2GI5nH6MlS+HaaSQ=";
  }) {}).pict-rs;
```
does work (if you don’t mind Import From Derivation. Otherwise, it could be adapted to use ``fetchurl``).

What didn’t worked was, after the migration for 0.4 was ran and switching to ``services.pict-rs.package = pkgs.pict-rs;`` was port binding, as it seems ``pict-rs`` 0.5, as configured in NixPkgs, does not respect the ``services.pict-rs.port`` port property (and 8080 is already used for... (check config) a custom hacky BOINC account manager).
