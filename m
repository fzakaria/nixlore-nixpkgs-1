From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: allow functional declaration within withPackages
Date: Tue, 31 Oct 2023 21:52:55 +0000
Message-ID: <264292.rc1378199597@nixpkgs.nixlore.dev>
In-Reply-To: <264292.rc1378193847@nixpkgs.nixlore.dev>
References: <264292@nixpkgs.nixlore.dev> <264292.rc1378193847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264292#discussion_r1378199597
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

I have no idea. @lucasew wrote that line, and I may need a sec to figure out how to migrate this to work with overrideAttrs. 

I don't know a way to override `withPackages` directly, but it probably will require overriding blender's `buildEnv` that's declared in `default.nix`, so it'd be something like `(blender.override { wrapperName = "withBpycv" }).withPackages ( ... )` or something

If we remove that outright it will be a breaking change
