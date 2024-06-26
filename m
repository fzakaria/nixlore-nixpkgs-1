From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Wed, 26 Jun 2024 14:21:38 +0000
Message-ID: <321649.c2191841619@nixpkgs.nixlore.dev>
In-Reply-To: <321649@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#issuecomment-2191841619
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a new suggestion for this package.

Currently, closure size is quite high overall. A big part of this is due to the fact that unrelated hosts files are still brought into the closure but never used (see: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/stevenblack.nix).

My suggestion for this was simple, include applicable overrides that can reduce closure size massively. This would look something like this

```nix
{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  nix-update-script,

  blockList ? [] # can add "fakenews" "gambling" "porn" "social", much like the module
}:
let
  inherit (lib) concatStringsSep optionals;

  # ripped from nixos module
  activatedHosts = []
    ++ optionals (elem "fakenews" blockList) [ "fakenews" ]
    ++ optionals (elem "gambling" blockList) [ "gambling" ]
    ++ optionals (elem "porn" blockList) [ "porn" ]
    ++ optionals (elem "social" blockList) [ "social" ];
  hostsPath = (if activatedHosts != [] then "alternates/" + concatStringsSep "-" activatedHosts else "") + "/hosts"
in stdenvNoCC.mkDerivation {
  # ...

  installPhase = ''
    mkdir -p $out
    cp ${hostsPath} $out
  '';
  
  # ...
}
```

This will then require a change in the nixos module, which I propose can be done somewhat like this:

```nix
{ config, lib, pkgs, ... }:
let
  inherit (lib) mkEnableOption mkIf mkOption types; 
  cfg = config.networking.stevenblack;
  package = pkgs.stevenblack-blocklist.override { blockList = cfg.block };
in {
  options.networking.stevenblack = {
    enable = mkEnableOption "the stevenblack hosts file blocklist.";

    block = mkOption {
      type = types.listOf (types.enum [ "fakenews" "gambling" "porn" "social" ]);
      default = [ ];
      description = "Additional blocklist extensions.";
    };
  };

  config = mkIf cfg.enable {
    networking.hostFiles = [ "${package}/hosts" ];
  };
}
```

These are big changes, and I'm very open to ideas of syntax or design details, however I think this change will be greatly beneficial overall.
