From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Sat, 06 Sep 2025 08:14:07 +0000
Message-ID: <355189.rc2326632233@nixpkgs.nixlore.dev>
In-Reply-To: <355189.patch.ff214e9d0e5e@nixpkgs.nixlore.dev>
References: <355189@nixpkgs.nixlore.dev> <355189.patch.ff214e9d0e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189#discussion_r2326632233
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/auto-layer.nix b/pkgs/build-support/docker/auto-layer.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +{
> +  closureRoots,
> +  excludePaths ? [ ],
> +  maxLayers ? 100,
> +  fromImage ? null,
> +  debug ? false,
> +}:

Can use `lib.extendMkDerivation` here. This would enable `overrideAttrs` to work.
