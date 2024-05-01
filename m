From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gema: init at 2.0
Date: Wed, 01 May 2024 05:24:19 +0000
Message-ID: <308152.rc1585901655@nixpkgs.nixlore.dev>
In-Reply-To: <308152.patch.8c89358d530a@nixpkgs.nixlore.dev>
References: <308152@nixpkgs.nixlore.dev> <308152.patch.8c89358d530a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308152#discussion_r1585901655
X-GitHub-Login: afh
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

Please avoid superfluous use of `pname` (see #277994 for details):
```suggestion
    url = "https://sourceforge.net/projects/gema/files/gema/gema-${finalAttrs.version}/gema-${finalAttrs.version}-source.tar.gz";
```
