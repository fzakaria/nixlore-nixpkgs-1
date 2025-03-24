From: "bobrippling" <bobrippling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ebusd: update to 24.1 and add new log facility option ("device")
Date: Mon, 24 Mar 2025 12:08:50 +0000
Message-ID: <391842.c2747911791@nixpkgs.nixlore.dev>
In-Reply-To: <391842@nixpkgs.nixlore.dev>
References: <391842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391842#issuecomment-2747911791
X-GitHub-Login: bobrippling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nathan-gs do you have a way I can use for testing this from a github PR/patch? Other than that it's ready to go

for instance, this gives me errors with nix-shell, short of duplicating the whole lambda I think:
```sh
nix-shell -E '
let
  pkgs = import <nixpkgs> {};
  lib = pkgs.lib;
  stdenv = pkgs.stdenv;
  ebusd = import (pkgs.fetchurl {
    url = "https://raw.githubusercontent.com/NixOS/nixpkgs/91f58b6bb0a235331afd831e10f34e9e9fc542a5/pkgs/by-name/eb/ebusd/package.nix";
    sha256 = "sha256-Pbg8+qfJ6suqTguEoipCgb6HwqeXFTuUxs2sSmh25DI="; #pkgs.lib.fakeSha256;
  }) { inherit pkgs lib stdenv; };
in
pkgs.mkShell {
  buildInputs = [ ebusd ];
}
'
```
