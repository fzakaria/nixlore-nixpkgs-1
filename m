From: "fred21O4" <fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: handle ror2mm:// links
Date: Mon, 26 May 2025 09:11:42 +0000
Message-ID: <410692.rc2106901737@nixpkgs.nixlore.dev>
In-Reply-To: <410692.rc2106283049@nixpkgs.nixlore.dev>
References: <410692@nixpkgs.nixlore.dev> <410692.rc2106283049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410692#discussion_r2106901737
X-GitHub-Login: fred21O4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
> @@ -95,11 +95,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        name = "r2modman";
> -      exec = "r2modman";
> +      exec = "r2modman %U";
>        icon = "r2modman";
>        desktopName = "r2modman";
>        comment = finalAttrs.meta.description;
>        categories = [ "Game" ];
> +      mimeTypes = [ "x-scheme-handler/ror2mm" ];

I also looked at R.E.P.O which also uses ror2mm:// so I assume all games
