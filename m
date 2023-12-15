From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teeworlds: apply patch for CVE-2021-43518
Date: Fri, 15 Dec 2023 10:40:39 +0000
Message-ID: <274336.rc1427826342@nixpkgs.nixlore.dev>
In-Reply-To: <274336.patch.b680d961a85c@nixpkgs.nixlore.dev>
References: <274336@nixpkgs.nixlore.dev> <274336.patch.b680d961a85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274336#discussion_r1427826342
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
> @@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
>      # Can't use fetchpatch or fetchpatch2 because of https://github.com/NixOS/nixpkgs/issues/32084
>      # Using fetchurl instead is also not a good idea, see https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-727223713
>      ./rename-VERSION-to-VERSION.txt.patch
> +    (fetchpatch {

```suggestion
    (fetchpatch2 {
```
