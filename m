From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: allow functional declaration within withPackages
Date: Tue, 31 Oct 2023 21:44:18 +0000
Message-ID: <264292.rc1378193847@nixpkgs.nixlore.dev>
In-Reply-To: <264292.patch.fe4c776ae9c4@nixpkgs.nixlore.dev>
References: <264292@nixpkgs.nixlore.dev> <264292.patch.fe4c776ae9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264292#discussion_r1378193847
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/wrapper.nix b/pkgs/applications/misc/blender/wrapper.nix
> @@ -2,17 +2,15 @@
> [...]
>  , makeWrapper
> -, python3Packages
> -}:
> -{ name ? "wrapped"
> -, packages ? []
> +, extraModules ? []
>  }:
> +{ name ? "wrapped" }:

Is this actually useful? I feel like moving it to `overrideAttrs` is fine, if people really really want this behavior for some reason.
