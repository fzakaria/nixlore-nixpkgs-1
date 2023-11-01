From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: allow functional declaration within withPackages
Date: Wed, 01 Nov 2023 00:02:33 +0000
Message-ID: <264292.rc1378270142@nixpkgs.nixlore.dev>
In-Reply-To: <264292.rc1378193847@nixpkgs.nixlore.dev>
References: <264292@nixpkgs.nixlore.dev> <264292.rc1378193847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264292#discussion_r1378270142
X-GitHub-Login: the-furry-hubofeverything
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

> You get emails when people reply to your thread, so no need for a ping. You can basically achieve this (I think?) with `blender.overrideAttrs(old: { name = "blender-fancy-${old.version}"; })`, which can be done in the `blender-with-packages` shim.

now its `(blender.withPackages ( ... )).overrideAttrs ({ pname = "blender-whatever"; })`
