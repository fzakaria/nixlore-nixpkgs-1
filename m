From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tldx: init at 1.2.6
Date: Sun, 01 Jun 2025 20:06:35 +0000
Message-ID: <412998.rc2119531556@nixpkgs.nixlore.dev>
In-Reply-To: <412998.patch.df69de18617a@nixpkgs.nixlore.dev>
References: <412998@nixpkgs.nixlore.dev> <412998.patch.df69de18617a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412998#discussion_r2119531556
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tldx/package.nix b/pkgs/by-name/tl/tldx/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "tldx";
> +  version = "1.0.0";
> +  commit = "9085db6bf292b243e22ee13442a8759acebbfcfd";

This is not typically done in Nixpkgs since it's fragile and cannot (currently) be updated by update scripts. I would advise against it. Just using the tag is okay for now.
