From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: make fetchpatch urls reproducible
Date: Mon, 10 Jun 2024 12:24:14 +0000
Message-ID: <318783.c2158205260@nixpkgs.nixlore.dev>
In-Reply-To: <318783@nixpkgs.nixlore.dev>
References: <318783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318783#issuecomment-2158205260
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

verified with 
```nix
{ pkgs ? import ./. {}, lib ? pkgs.lib, ... }:
let
  patches = with pkgs; [
      libsbml.patches
      webtorrent_desktop.patches
      python311Packages.xgboost.patches
      python313Packages.xgboost.patches
      python311Packages.pymilter.patches
      python313Packages.pymilter.patches
      python311Packages.dazl.patches
      python313Packages.dazl.patches
      mpvScripts.mpv-notify-send.patches
      modern-cpp-kafka.patches
      git-branchless.patches
      [(pkgs.fetchpatch {
        name = "vimus-libmpd-haskell-pull-138.patch";
        url = "https://github.com/vimus/libmpd-haskell/compare/95d3b3bab5858d6d1f0e079d0ab7c2d182336acb...f1cbf247261641565a3937b90721f7955d254c5e.patch";
        sha256 = "Q4fA2J/Tq+WernBo+UIMdj604ILOMlIYkG4Pr046DfM=";
      })]
 ];
in lib.pipe patches [
  lib.flatten
  (builtins.filter lib.isDerivation)
  (builtins.map (drv:
    drv.overrideAttrs (old: {
      name = "invalidated-${old.name}";
    })
  ))
]
```
