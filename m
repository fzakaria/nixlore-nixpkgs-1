From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcget: use cargo-tauri.hook
Date: Thu, 15 May 2025 11:39:18 +0000
Message-ID: <407144.rc2090973691@nixpkgs.nixlore.dev>
In-Reply-To: <407144.rc2090931868@nixpkgs.nixlore.dev>
References: <407144@nixpkgs.nixlore.dev> <407144.rc2090931868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407144#discussion_r2090973691
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -76,30 +80,25 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  # don't automatically wrap binary to avoid double wrapping it
> +  dontWrapGApps = true;
> +
> +  postFixup =
> +    # WEBKIT_DISABLE_COMPOSITING_MODE essential in NVIDIA + compositor https://github.com/NixOS/nixpkgs/issues/212064#issuecomment-1400202079
> +    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> +      wrapGApp "$out/bin/LRCGET" \
> +        --set WEBKIT_DISABLE_COMPOSITING_MODE 1

True, I'll change it once I get back home
