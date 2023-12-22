From: "ipoupaille" <ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cnijfilter_2_80 : filter crash
Date: Fri, 22 Dec 2023 22:11:03 +0000
Message-ID: <276125.c1868100494@nixpkgs.nixlore.dev>
In-Reply-To: <276125@nixpkgs.nixlore.dev>
References: <276125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276125#issuecomment-1868100494
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed the package with configuration.nix:
```nix
services.printing.enable = true;
programs.system-config-printer.enable = true;
services.printing.drivers = [ pkgs.cnijfilter_2_80 ];
```

I tried to print using LibreOffice writer on flatpak.
If i pin cnijfilter_2_80 from nixos-23.05, it is working:
```nix
{ pkgs, config, ... }:
let
  pinnedPkgs = import
    (pkgs.fetchFromGitHub {
      owner = "NixOS";
      repo = "nixpkgs";
      rev = "b2566f4f897ac6224e094b167d9488d03e157f28";
      sha256 = "sha256-u3XeJVRe/Q975nwFE+6ALEwypMKJEELMJKDAhSKyq3M=";
    })
    { config = config.nixpkgs.config; };
in
{
  services.printing.drivers = [ pinnedPkgs.cnijfilter_2_80 ];
}
```
