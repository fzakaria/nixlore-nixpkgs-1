From: "quag" <quag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gema: init at 2.0
Date: Wed, 01 May 2024 05:55:46 +0000
Message-ID: <308152.rc1585916277@nixpkgs.nixlore.dev>
In-Reply-To: <308152.rc1585901655@nixpkgs.nixlore.dev>
References: <308152@nixpkgs.nixlore.dev> <308152.rc1585901655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308152#discussion_r1585916277
X-GitHub-Login: quag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gema/package.nix b/pkgs/by-name/ge/gema/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gema";
> +  version = "2.0";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/gema/files/gema/${finalAttrs.pname}-${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}-source.tar.gz";

Thanks! After reading #27994 it makes sense that pname shouldn't be used in the url. For example, it could be reasonable to want to install two different versions of a package (say gema) each with different names and different patches applied. Changing the pname would prevent this.
