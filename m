From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Mon, 17 Jun 2024 21:37:07 +0000
Message-ID: <320475.rc1643456931@nixpkgs.nixlore.dev>
In-Reply-To: <320475.patch.a20e099c9a3b@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.patch.a20e099c9a3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1643456931
X-GitHub-Login: Ericson2314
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

Maybe this wrapping stuff should be left for later? Not really sure what it is yet.
