From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 17 Jan 2025 03:18:16 +0000
Message-ID: <369283.rc1919497263@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1917282471@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1917282471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1919497263
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +{
> +  nativeBuildInputs ? [ ],
> +  typstDeps ? [ ],
> +  ...
> +}@attrs:
> +let
> +  cleanAttrs = lib.flip lib.removeAttrs [ "typstDeps" ];

It is passed to `mkDerivation` derivation
https://github.com/NixOS/nixpkgs/blob/f7a7c38cf55d59517820bf47d675e5fe5a78c679/pkgs/build-support/build-typst-package.nix#L36-L38
