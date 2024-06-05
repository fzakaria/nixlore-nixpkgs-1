From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LPCNet: init at 0.5
Date: Wed, 05 Jun 2024 06:41:31 +0000
Message-ID: <316920.rc1627069800@nixpkgs.nixlore.dev>
In-Reply-To: <316920.rc1626680419@nixpkgs.nixlore.dev>
References: <316920@nixpkgs.nixlore.dev> <316920.rc1626680419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316920#discussion_r1627069800
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lp/LPCNet/package.nix b/pkgs/by-name/lp/LPCNet/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "drowe67";
> +    repo = "LPCNet";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-9VxPD5GAIymr9TOAZmL69y+bcGAkdIJ6//EIeHDX9AQ=";
> +    # Also download prebuilt neural network model that is needed during the build.
> +    postFetch = ''
> +      mkdir $out/build
> +      curl \

> Wouldn't it be cleaner to use a separate `fetchurl` for the training data tarball (and link into the build dir)? That would decouple the code and the dataset.

I was thinking about it, but I find it cleaner the fact that we have only 1 hash to maintain, and not 2... However choosing one or the other won't be significant in terms of version bumps to the package, as this tarball hasn't changed for a few years.
