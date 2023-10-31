From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: allow functional declaration within withPackages
Date: Tue, 31 Oct 2023 21:58:23 +0000
Message-ID: <264292.rc1378203127@nixpkgs.nixlore.dev>
In-Reply-To: <264292.rc1378193847@nixpkgs.nixlore.dev>
References: <264292@nixpkgs.nixlore.dev> <264292.rc1378193847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264292#discussion_r1378203127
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

You get emails when people reply to your thread, so no need for a ping. You can basically achieve this (I think?) with `blender.overrideAttrs(old: { name = "blender-fancy-${old.version}"; })`, which can be done in the `blender-with-packages` shim.
