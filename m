From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanillatd: cleaning
Date: Wed, 08 Jan 2025 08:20:35 +0000
Message-ID: <372053.rc1906715549@nixpkgs.nixlore.dev>
In-Reply-To: <372053.rc1906692853@nixpkgs.nixlore.dev>
References: <372053@nixpkgs.nixlore.dev> <372053.rc1906692853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372053#discussion_r1906715549
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
> @@ -112,6 +120,51 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  passthru =
> +    let
> +      packages = callPackage ./passthru-packages.nix { inherit appName; };

> Humm, these are plugins right? we are exposing them as passthru, but will this show up on search.nixos.org? (Likely not)

No, but do we want them there ? I don't know.



> Then perhaps we might need to configure a `vanillatdPackages` with a `recurseIntoAttrs` so these are properly indexed.
> 
> Checkout `hyprlandPlugins`:
> 
> https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
> 
> based on which I have packaged `scx` as well: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/scx/default.nix

Ok thanks for the pointers, I will have a look.
