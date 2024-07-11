From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmtrans: init at 1.2, libbassmidi: init at 2.4.15.3
Date: Thu, 11 Jul 2024 01:42:02 +0000
Message-ID: <321129.c2221827406@nixpkgs.nixlore.dev>
In-Reply-To: <321129@nixpkgs.nixlore.dev>
References: <321129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321129#issuecomment-2221827406
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a build error:

```
error:
       … while querying the derivation named 'vgmtrans-1.1-unstable-2024-06-16'

       … while calling the 'getAttr' builtin

         at /builtin/derivation.nix:19:19: (source not available)

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'vgmtrans-1.1-unstable-2024-06-16'
         whose name attribute is located at /home/keenan/.cache/nixpkgs-review/pr-321129-3/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'postInstall' of derivation 'vgmtrans-1.1-unstable-2024-06-16'

         at /home/keenan/.cache/nixpkgs-review/pr-321129-3/nixpkgs/pkgs/by-name/vg/vgmtrans/package.nix:32:3:

           31|
           32|   postInstall =
             |   ^
           33|     let

       … from call site

         at /home/keenan/.cache/nixpkgs-review/pr-321129-3/nixpkgs/pkgs/by-name/vg/vgmtrans/package.nix:36:11:

           35|         lib.optionalString stdenv.isAarch64 "aarch64/"
           36|         + lib.optionalString stdenv.isUnix "lib"
             |           ^
           37|         + "bass{,midi}"

       … while calling 'optionalString'

         at /home/keenan/.cache/nixpkgs-review/pr-321129-3/nixpkgs/lib/strings.nix:268:5:

          267|     # String to return if condition is true
          268|     string: if cond then string else "";
             |     ^
          269|

       error: attribute 'isUnix' missing

       at /home/keenan/.cache/nixpkgs-review/pr-321129-3/nixpkgs/pkgs/by-name/vg/vgmtrans/package.nix:36:30:

           35|         lib.optionalString stdenv.isAarch64 "aarch64/"
           36|         + lib.optionalString stdenv.isUnix "lib"
             |                              ^
           37|         + "bass{,midi}"
https://github.com/NixOS/nixpkgs/pull/321129 failed to build: Failed to list packages: nix-env failed with exit code 1
```
