From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postfixadmin: 3.3.13 -> 3.3.15
Date: Tue, 11 Feb 2025 21:27:53 +0000
Message-ID: <362517.rc1951632872@nixpkgs.nixlore.dev>
In-Reply-To: <362517.patch.622033733c68@nixpkgs.nixlore.dev>
References: <362517@nixpkgs.nixlore.dev> <362517.patch.622033733c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362517#discussion_r1951632872
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
> @@ -24,11 +24,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      homepage = "https://postfixadmin.sourceforge.io/";
> -    maintainers = with lib.maintainers; [ globin ];
> -    license = lib.licenses.gpl2Plus;
> -    platforms = lib.platforms.all;
> +    maintainers = with maintainers; [ globin ];
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;
>    };

I think consensus is to go the other way and **not** use `with lib`, see #208242.
