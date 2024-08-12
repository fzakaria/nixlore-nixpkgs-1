From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.isNixos
Date: Mon, 12 Aug 2024 02:33:26 +0000
Message-ID: <333977.c2283020693@nixpkgs.nixlore.dev>
In-Reply-To: <333977@nixpkgs.nixlore.dev>
References: <333977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333977#issuecomment-2283020693
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my bad English.
I didn't know `_class` argument, it will help me, Thanks!
However `_class` seems to be applied entire modules and I wanna do like this.
It's **NOT** my purpose something like `meta.platforms = lib.platforms.nixos` in packages' derivations.
Is there no other way but to create my own `isNixos` option?
```nix
{ config, lib, pkgs, ... }:

with lib;
let
  cfg = config.example;
in
{
  options = <...>;
  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      #somepackages
    ] ++ optionals stdenv.isNixos [
      #nixosOnlyPackages
    ];

    programs.nixosOnly.enable = pkgs.stdenv.isNixos;
  };
}
