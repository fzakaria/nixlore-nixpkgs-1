From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gema: init at 2.0
Date: Wed, 01 May 2024 04:32:16 +0000
Message-ID: <308152.rc1585868115@nixpkgs.nixlore.dev>
In-Reply-To: <308152.patch.8c89358d530a@nixpkgs.nixlore.dev>
References: <308152@nixpkgs.nixlore.dev> <308152.patch.8c89358d530a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308152#discussion_r1585868115
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gema/package.nix b/pkgs/by-name/ge/gema/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gema";
> +  version = "2.0";
> +
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/gema/code.git";

I think fetching source archives is preferred over a (shallow?) git clone (_note to self: look into the implementation of `fetchgit` to check its performance impact_). Would using the following release archive be an acceptable alternative, @quag?

https://sourceforge.net/projects/gema/files/gema/gema-2.0/gema-2.0-source.tar.gz/download

This would allow vor `finalAttrs.version` to be used without the need to `replaceStrings` (see below).
