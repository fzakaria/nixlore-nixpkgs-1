From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 15 Jan 2025 20:16:58 +0000
Message-ID: <369283.rc1917280727@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1917280727
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ...
> +}@attrs:
> +let
> +  cleanAttrs = lib.flip lib.removeAttrs [ "typstDeps" ];
> +in
> +stdenvNoCC.mkDerivation (
> +  (cleanAttrs attrs)
> +  // (with attrs; {

Please remove the `with` going over the whole derivation. It's much clearer to just use `attrs.key` instead of having them be pulled into scope with the `with`.
