From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimx: unstable -> 8.0
Date: Fri, 23 Aug 2024 13:22:47 +0000
Message-ID: <336754.rc1728968537@nixpkgs.nixlore.dev>
In-Reply-To: <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
References: <336754@nixpkgs.nixlore.dev> <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336754#discussion_r1728968537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -18,57 +21,31 @@ in stdenv.mkDerivation rec {
> [...]
>      substituteInPlace ./shared/gimxcontroller/include/x360.h \
> -      --replace "0x045e" "0x0e6f" --replace "0x028e" "0x0213"
> +      --replace "0x045e" "0x0e6f" \
> +      --replace "0x028e" "0x0213"
>      substituteInPlace ./loader/firmware/EMU360.hex \
>        --replace "1B210001" "1B211001" \
>        --replace "09210001" "09211001" \
>        --replace "5E048E021001" "6F0E13020001"

Those should all use --replace-fail
