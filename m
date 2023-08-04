From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package set standardization
Date: Fri, 04 Aug 2023 14:04:34 +0000
Message-ID: <295031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295031
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Package Set Standardization
Ensure the package sets in Nixpkgs use a common interface and implementation.

## Problem
Package sets are a concept used in Nixpkgs, but not often documented and explained. This is the mechanism that is used to create a scope (https://github.com/NixOS/nixpkgs/blob/master/lib/customisation.nix) and supports the callPackage design pattern. There are a few of these in Nixpkgs, top-level, pythonPackages, perlPackages, etc. Any attempt to manipulate these in a common manner runs into issue where they concept is used/implemented/exposed in a slightly different way. Eg perlPackages and phpPackages are constructed differently:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/php-packages.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/perl-packages.nix
Another place of complexity is pythonPackages.

Many of the package sets do seem to follow a common pattern:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/octave-packages.nix#L24
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/qt6-packages.nix#L13


## Consequences
The mechanism is often discussed and confused with overlays.
The mechanism can be confusing, but also helpful: https://summer.nixos.org/blog/callpackage-a-tool-for-the-lazy/

Tooling to manage and manipulate these package sets become more awkward.

## Potential issues
Cross-compilation and makeScopeWithSplicing are more complex: https://github.com/NixOS/nixpkgs/blob/master/lib/customisation.nix#L282
Picking an implementation that can accommodate the various needs. (what are they?)
Duplicate of https://github.com/nixpkgs-architecture/issues/issues/1 ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295031
