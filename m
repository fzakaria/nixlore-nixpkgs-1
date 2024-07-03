From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Wed, 03 Jul 2024 03:26:44 +0000
Message-ID: <320475.rc1663428276@nixpkgs.nixlore.dev>
In-Reply-To: <320475.rc1643456931@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.rc1643456931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1663428276
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/getty.nix b/pkgs/os-specific/bsd/freebsd/pkgs/getty.nix
> @@ -0,0 +1,21 @@
> [...]
> +mkDerivation {
> +  path = "libexec/getty";
> +
> +  postPatch = ''
> +    sed -E -i -e "s|/usr/bin/login|${
> +      if useWrappedLogin then "/run/wrappers/bin/login" else "${login}/bin/login"
> +    }|g" $BSDSRCDIR/libexec/getty/*.h
> +  '';

I changed the parameter to be the wrappedLogin path itself, null if unused, as we discussed on matrix. You should go complain to the other package maintainers for their packages that hardcode wrapper paths!
