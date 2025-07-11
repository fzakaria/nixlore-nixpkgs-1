From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: 0-unstable-2024-11-08 -> 0-unstable-2025-05-17
Date: Fri, 11 Jul 2025 09:41:08 +0000
Message-ID: <422800.c3061542288@nixpkgs.nixlore.dev>
In-Reply-To: <422800@nixpkgs.nixlore.dev>
References: <422800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422800#issuecomment-3061542288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, checking out your branch, I'm unable to build the package:
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'linux-wallpaperengine-0-unstable-2025-05-17'
         whose name attribute is located at /home/gaetan/nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'cmakeFlags' of derivation 'linux-wallpaperengine-0-unstable-2025-05-17'
         at /home/gaetan/nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:732:11:
          731|         // {
          732|           cmakeFlags = makeCMakeFlags attrs;
             |           ^
          733|           mesonFlags = makeMesonFlags attrs;

       error: assertion '((lib).isString value)' failed
       at /home/gaetan/nix/nixpkgs/lib/strings.nix:2178:5:
         2177|     assert (lib.isString feature);
         2178|     assert (lib.isString value);
             |     ^
         2179|     cmakeOptionType "string" feature value;
```
