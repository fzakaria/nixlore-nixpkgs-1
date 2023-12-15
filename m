From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teeworlds: apply patch for CVE-2021-43518
Date: Fri, 15 Dec 2023 11:00:58 +0000
Message-ID: <274336.rc1427845593@nixpkgs.nixlore.dev>
In-Reply-To: <274336.rc1427833660@nixpkgs.nixlore.dev>
References: <274336@nixpkgs.nixlore.dev> <274336.rc1427833660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274336#discussion_r1427845593
X-GitHub-Login: LeSuisse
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

`minimum()` is not defined in Teeworlds 0.7.5. The PR you mention is only present in  `master` so we cannot pull https://github.com/teeworlds/teeworlds/commit/7e81ae1aac5dc4dc80b064262a4cef57d1361ce4 directly without making some changes. Given those changes has already been made by the Debian maintainers I preferred to pull that instead of maintaining our own patch.
