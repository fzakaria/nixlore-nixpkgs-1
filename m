From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Sat, 31 May 2025 17:05:38 +0000
Message-ID: <412535.rc2118069028@nixpkgs.nixlore.dev>
In-Reply-To: <412535.patch.3f08a8c69177@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev> <412535.patch.3f08a8c69177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#discussion_r2118069028
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/heimer/default.nix b/pkgs/applications/misc/heimer/default.nix
> @@ -27,13 +27,13 @@ mkDerivation rec {
> [...]
>      mainProgram = "heimer";
>      homepage = "https://github.com/juzzlin/Heimer";
>      changelog = "https://github.com/juzzlin/Heimer/blob/${version}/CHANGELOG";
> -    license = licenses.gpl3Plus;
> -    maintainers = [ ];
> -    platforms = platforms.linux;
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ ];

Another instance here.
