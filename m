From: "jarrodsfarrell" <jarrodsfarrell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Obsidian
Date: Tue, 11 Jun 2024 14:28:11 +0000
Message-ID: <319068.c2160911132@nixpkgs.nixlore.dev>
In-Reply-To: <319068@nixpkgs.nixlore.dev>
References: <319068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319068#issuecomment-2160911132
X-GitHub-Login: jarrodsfarrell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until this is fixed, currently using this for my `home-manager` configuration. Translate as needed for system-level installs.
```nix
{ config, pkgs, lib, ... }:
let
  nixpkgs_24_05_stable = import (fetchTarball {
    name = "nixpkgs-24.05-stable";
    url = "https://github.com/NixOS/nixpkgs/archive/refs/tags/24.05.tar.gz";
    sha256 = "1lr1h35prqkd1mkmzriwlpvxcb34kmhc9dnr48gkm8hh089hifmx";
  }) {
    # If necessary
    config.allowUnfreePredicate = pkg:
      builtins.elem (lib.getName pkg) [
        "obsidian"
      ];
  };
in
{
  home.packages = with pkgs; [
    # ...
    nixpkgs_24_05_stable.obsidian
    # ...
  ];
}
```
