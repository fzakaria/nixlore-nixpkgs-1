From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glamoroustoolkit: 1.0.11 -> 1.0.42
Date: Thu, 05 Sep 2024 13:24:17 +0000
Message-ID: <339709.c2331677377@nixpkgs.nixlore.dev>
In-Reply-To: <339709@nixpkgs.nixlore.dev>
References: <339709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339709#issuecomment-2331677377
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A little suggestion:
> ...
```
> nix-build -E '((import <nixpkgs> {}).callPackage(import ./default.nix) {})'                                                        3:16PM
error:
       … while calling the 'abort' builtin

         at /nix/store/1h99qq6970gkx3j0m9w4yrrl9y99y1nk-source/lib/customisation.nix:269:13:

          268|        # which is especially relevant with allowAliases = false
          269|        else abort "lib.customisation.callPackageWith: ${error}";
             |             ^
          270|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "zenity" at /home/alistair/nixos/nixpkgs/pkgs/development/tools/glamoroustoolkit/default.nix:2, did you mean "zenith" or "zinit"?'
```
I wonder if this is an issue with zenity being moved from `pkgs.gnome.zenity` to a by-name package `pkgs.zenity`?
