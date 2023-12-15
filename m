From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teeworlds: apply patch for CVE-2021-43518
Date: Fri, 15 Dec 2023 10:49:14 +0000
Message-ID: <274336.rc1427834193@nixpkgs.nixlore.dev>
In-Reply-To: <274336.patch.b680d961a85c@nixpkgs.nixlore.dev>
References: <274336@nixpkgs.nixlore.dev> <274336.patch.b680d961a85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274336#discussion_r1427834193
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
> +      name = "CVE-2021-43518.patch";
> +      url = "https://salsa.debian.org/games-team/teeworlds/-/raw/a6c4b23c1ce73466e6d89bccbede70e61e8c9cba/debian/patches/CVE-2021-43518.patch";
> +      hash = "sha256-2MmsucaaYjqLgMww1492gNmHmvBJm/NED+VV5pZDnBY=";

```suggestion
      hash = "";
```
The hash needs to be adjusted after the other changes of course.
