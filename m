From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 5.28.1 -> 5.35.0
Date: Sun, 25 May 2025 18:25:05 +0000
Message-ID: <410675.rc2106273238@nixpkgs.nixlore.dev>
In-Reply-To: <410675.patch.15f927506ce5@nixpkgs.nixlore.dev>
References: <410675@nixpkgs.nixlore.dev> <410675.patch.15f927506ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410675#discussion_r2106273238
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
> @@ -100,6 +68,18 @@ buildGoModule rec {
> [...]
> +      makeDesktopItem \
> +        --name "GURPS Character Sheet" \
> +        --exec "gcs" \
> +        --comment "${meta.description}" \
> +        --desktop-file $out/share/applications/gcs.desktop \
> +        --categories "Game;Roleplaying;"
> +    ''}
> +

This is very incorrect, since `makeDesktopItem` is not a setup hook, nor a helper shell function. It's a nix helper function.

I will be sending a correct version soon.

Can I ask how you came up with this piece of code? The docs has no mention of it being used like this...
