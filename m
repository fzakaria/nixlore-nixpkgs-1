From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arena: update meta
Date: Fri, 26 Apr 2024 08:29:10 +0000
Message-ID: <306870.rc1580672615@nixpkgs.nixlore.dev>
In-Reply-To: <306870.patch.09696d2f66e2@nixpkgs.nixlore.dev>
References: <306870@nixpkgs.nixlore.dev> <306870.patch.09696d2f66e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306870#discussion_r1580672615
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/arena/default.nix b/pkgs/games/arena/default.nix
> @@ -68,6 +68,8 @@ stdenv.mkDerivation rec {
>        chess board & DGT clocks and much more.
>      '';
>      license = lib.licenses.unfree;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    homepage = "http://www.playwitharena.de";
>      platforms = ["x86_64-linux"];
>      hydraPlatforms = lib.platforms.none;

Please also remove this. Hydra doesn't build unfree packages so this is not needed.
