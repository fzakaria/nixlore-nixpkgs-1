From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotify-server{,.ui}: modernize; remove Go reference
Date: Mon, 30 Jun 2025 12:08:02 +0000
Message-ID: <421071.rc2174922545@nixpkgs.nixlore.dev>
In-Reply-To: <421071.patch.895138d1b713@nixpkgs.nixlore.dev>
References: <421071@nixpkgs.nixlore.dev> <421071.patch.895138d1b713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421071#discussion_r2174922545
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotify-server/package.nix b/pkgs/by-name/go/gotify-server/package.nix
> @@ -28,20 +28,19 @@ buildGoModule (finalAttrs: {
> [...]
> -    # derivation.
> -    inherit (finalAttrs.ui) offlineCache;
> -    updateScript = nix-update-script { };
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--subpackage"
> +        "ui"
> +      ];

Nice! Have you tested this?
