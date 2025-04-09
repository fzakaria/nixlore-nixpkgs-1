From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: substitue /usr/share with /run/current-system/sw/share
Date: Wed, 09 Apr 2025 08:49:20 +0000
Message-ID: <397209.rc2034819673@nixpkgs.nixlore.dev>
In-Reply-To: <397209.rc2034368521@nixpkgs.nixlore.dev>
References: <397209@nixpkgs.nixlore.dev> <397209.rc2034368521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397209#discussion_r2034819673
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
> @@ -20,6 +21,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-4b4laUXTnAbdngLVh8/dD144m9QrGReSEjRZoNR6Iks=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace config/src/lib.rs data/v1/all src/wallpaper.rs \
> +      --replace-fail '/usr/share' '/run/current-system/sw/share'

The easiest thing would probably be to have upstream read an environment variable, falling back to /usr/share if unset.
