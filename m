From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: allow functional declaration within withPackages
Date: Tue, 31 Oct 2023 23:06:25 +0000
Message-ID: <264292.rc1378245226@nixpkgs.nixlore.dev>
In-Reply-To: <264292.rc1378193847@nixpkgs.nixlore.dev>
References: <264292@nixpkgs.nixlore.dev> <264292.rc1378193847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264292#discussion_r1378245226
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

> > Is this actually useful? I feel like moving it to `overrideAttrs` is fine, if people really really want this behavior for some reason.
> 
> It's for the suffix of some stuff like desktop items so when installing it differentiate between each wrapper generated. As far as I remember.

Wait a minute... could this mean that multiple version of blender could theoretically be installed *at the same time* with this wrapper?

This... could change things

(I should probably stay within scope for now though)
