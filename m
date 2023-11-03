From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Scons: refactor
Date: Fri, 03 Nov 2023 16:25:01 +0000
Message-ID: <264057.c1792748346@nixpkgs.nixlore.dev>
In-Reply-To: <264057@nixpkgs.nixlore.dev>
References: <264057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264057#issuecomment-1792748346
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 4411614dfde17dadbeee71ae2db3393a1d87e636 `all-packages.nix: remove whitespaces` removed

> sconsPackages = dontRecurseIntoAttrs (callPackage ../development/tools/build-managers/scons { });

and broke the eval that builds available packages list:
```
$ nix-env -qa --json --arg config 'import <nixpkgs/pkgs/top-level/packages-config.nix>' --option build-users-group '""' -I nixpkgs=$PWD -f $PWD
...
error:
       … in the left operand of the update (//) operator

         at /tmp/z/nixpkgs/lib/attrsets.nix:1049:11:

         1048|     attrs:
         1049|     attrs // { recurseForDerivations = true; };
             |           ^
         1050|

       error: attribute 'sconsPackages' missing

       at /tmp/z/nixpkgs/pkgs/top-level/packages-config.nix:9:86:

            8|   # purposes of the index.
            9|   packageOverrides = super: with super; lib.mapAttrs (_: set: recurseIntoAttrs set) {
             |                                                                                      ^
           10|     inherit (super)
```
Should it be removed from more places or removal was accidental?
