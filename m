From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcget: use cargo-tauri.hook
Date: Thu, 15 May 2025 11:15:16 +0000
Message-ID: <407144.rc2090931868@nixpkgs.nixlore.dev>
In-Reply-To: <407144.patch.9887ab90ba45@nixpkgs.nixlore.dev>
References: <407144@nixpkgs.nixlore.dev> <407144.patch.9887ab90ba45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407144#discussion_r2090931868
X-GitHub-Login: Scrumplex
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

Why not

```nix
    gappsWrapperArgs+=(
      # WEBKIT_DISABLE_COMPOSITING_MODE essential in NVIDIA + compositor https://github.com/NixOS/nixpkgs/issues/212064#issuecomment-1400202079
      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
    )
```

instead?
