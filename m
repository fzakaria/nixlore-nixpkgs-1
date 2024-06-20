From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clean up cross bootstrapping
Date: Thu, 20 Jun 2024 14:45:47 +0000
Message-ID: <320852.rc1647707600@nixpkgs.nixlore.dev>
In-Reply-To: <320852.rc1645525717@nixpkgs.nixlore.dev>
References: <320852@nixpkgs.nixlore.dev> <320852.rc1645525717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320852#discussion_r1647707600
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -41,25 +41,43 @@ in lib.init bootStages ++ [
> [...]
> +
> +      cc = null;
> +      hasCC = false;
> +
> +      extraNativeBuildInputs = old.extraNativeBuildInputs
> +        ++ lib.optionals
> +             (hostPlatform.isLinux && !buildPlatform.isLinux)
> +             [ buildPackages.patchelf ]

I suppose [glass houses](https://github.com/rhelmot/nixpkgs/blob/a7cf88713e88a75074eaaf65c21692a2fc5542c1/pkgs/stdenv/freebsd/default.nix#L315) and so forth
