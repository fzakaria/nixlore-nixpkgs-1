From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Mon, 17 Jun 2024 23:16:10 +0000
Message-ID: <320475.rc1643530729@nixpkgs.nixlore.dev>
In-Reply-To: <320475.rc1643456931@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.rc1643456931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1643530729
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

What's wrong with it? we are in fact doing suid binary wrappers on nixbsd and they work fine. Would you rather it default to off? What's the practical use of running a non-suid login binary?
