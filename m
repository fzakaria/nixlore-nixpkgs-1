From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Sat, 31 May 2025 17:06:07 +0000
Message-ID: <412535.rc2118069096@nixpkgs.nixlore.dev>
In-Reply-To: <412535.patch.3f08a8c69177@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev> <412535.patch.3f08a8c69177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#discussion_r2118069096
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/valentina/default.nix b/pkgs/applications/misc/valentina/default.nix
> @@ -54,12 +54,12 @@ stdenv.mkDerivation rec {
> [...]
>      homepage = "https://smart-pattern.com.ua/";
>      changelog = "https://gitlab.com/smart-pattern/valentina/-/blob/v${version}/ChangeLog.txt";
> -    license = licenses.gpl3Plus;
> -    platforms = platforms.linux;
> -    maintainers = [ ];
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ ];

Same here.
