From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Sat, 06 Sep 2025 19:05:01 +0000
Message-ID: <355189.rc2328237798@nixpkgs.nixlore.dev>
In-Reply-To: <355189.rc2326632233@nixpkgs.nixlore.dev>
References: <355189@nixpkgs.nixlore.dev> <355189.rc2326632233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189#discussion_r2328237798
X-GitHub-Login: winterqt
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

`overrideAttrs` would work all the same even if this used `lib.extendMkDerivation`, since the default arguments don't use the `mkDerivation` fixed point, no?
