From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: substitue /usr/share with /run/current-system/sw/share
Date: Wed, 09 Apr 2025 08:51:13 +0000
Message-ID: <397209.rc2034823177@nixpkgs.nixlore.dev>
In-Reply-To: <397209.rc2034368521@nixpkgs.nixlore.dev>
References: <397209@nixpkgs.nixlore.dev> <397209.rc2034368521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397209#discussion_r2034823177
X-GitHub-Login: thefossguy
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

I opened a PR upstream: https://github.com/pop-os/cosmic-bg/pull/81

Waiting for inputs from maintainers if I did the right thing or should improve something.
