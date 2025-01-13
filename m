From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Mon, 13 Jan 2025 11:09:33 +0000
Message-ID: <369283.rc1913022698@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1912529484@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1912529484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1913022698
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  pkgs,
> +  stdenvNoCC,
> +}:
> +{
> +  buildInputs ? [ ],
> +  typstDeps ? [ ],

It is used to propagate dependency of a typst package to other typst packages to the final Typst environment. See https://github.com/NixOS/nixpkgs/blob/3c713e7648e0343ad4a88ad9d9cb36609d27c64e/pkgs/by-name/ty/typst/with-packages.nix#L16-L21. As a result, users won't need to specify Typst packages that are not _directly_ used.
