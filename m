From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotify-server{,.ui}: modernize; remove Go reference
Date: Mon, 30 Jun 2025 14:26:05 +0000
Message-ID: <421071.rc2175210168@nixpkgs.nixlore.dev>
In-Reply-To: <421071.rc2174922545@nixpkgs.nixlore.dev>
References: <421071@nixpkgs.nixlore.dev> <421071.rc2174922545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421071#discussion_r2175210168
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

> Yes, I’ve tested it and everything works as expected.

Could you please share exactly how did you test it? The automatic updates for these package is pretty important to me, as upstream releases updates to it rather frequently.
