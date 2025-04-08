From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openct: unbreak, modernize
Date: Tue, 08 Apr 2025 15:17:25 +0000
Message-ID: <396964.rc2033437215@nixpkgs.nixlore.dev>
In-Reply-To: <396964.rc2032979395@nixpkgs.nixlore.dev>
References: <396964@nixpkgs.nixlore.dev> <396964.rc2032979395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396964#discussion_r2033437215
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openct/package.nix b/pkgs/by-name/op/openct/package.nix
> @@ -10,21 +10,24 @@
> [...]
>  
>    postPatch = ''
> -    sed -i 's,$(DESTDIR),$(out),g' etc/Makefile.am
> +    substituteInPlace etc/Makefile.am \
> +      --replace-fail "DESTDIR" "out"
>    '';
>  
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";

I'm fine adding this, but the pr has been open for over a year without any movement so I think it's unlikely to get fixed upstream.
