From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] expo-orbit: init at 2.0.4
Date: Fri, 06 Jun 2025 14:03:12 +0000
Message-ID: <413657.rc2132262842@nixpkgs.nixlore.dev>
In-Reply-To: <413657.patch.4ce15f6817ad@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev> <413657.patch.4ce15f6817ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657#discussion_r2132262842
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expo-orbit/update.sh b/pkgs/by-name/ex/expo-orbit/update.sh
> @@ -0,0 +1,34 @@
> [...]
> +  VER="$1"; ARCH="$2"
> +  URL="https://github.com/expo/orbit/releases/download/expo-orbit-v${VER}/expo-orbit_${VER}_${ARCH}.deb"
> +  nix-prefetch "{ stdenv, fetchzip }:
> +stdenv.mkDerivation rec {
> +  pname = \"expo-orbit\"; version = \"${VER}\";
> +  src = fetchurl { url = \"$URL\"; };
> +}
> +"

Why not just `nix store prefetch-file --json $URL | jq -r '.hash'`?
