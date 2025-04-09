From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: substitue /usr/share with /run/current-system/sw/share
Date: Wed, 09 Apr 2025 03:10:19 +0000
Message-ID: <397209.rc2034368521@nixpkgs.nixlore.dev>
In-Reply-To: <397209.patch.9c2b8f98b7be@nixpkgs.nixlore.dev>
References: <397209@nixpkgs.nixlore.dev> <397209.patch.9c2b8f98b7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397209#discussion_r2034368521
X-GitHub-Login: JohnRTitor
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

So as I understand it, cosmic-bg will fallback to this background if no background is set.

Question is, which package provides this particular wallpaper?

https://github.com/pop-os/cosmic-bg/blob/d41c8506ed5c44afd51f74bdb56f620e1dec1ffc/config/src/lib.rs#L142

This will not work with non NixOS distros at all, I hope we will find a different solution.
