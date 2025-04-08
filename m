From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openct: unbreak, modernize
Date: Tue, 08 Apr 2025 02:06:55 +0000
Message-ID: <396964.rc2032263517@nixpkgs.nixlore.dev>
In-Reply-To: <396964.patch.0f9261e03d21@nixpkgs.nixlore.dev>
References: <396964@nixpkgs.nixlore.dev> <396964.patch.0f9261e03d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396964#discussion_r2032263517
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openct/package.nix b/pkgs/by-name/op/openct/package.nix
> @@ -10,21 +10,23 @@
> [...]
> -    rev = "${pname}-${version}";
> -    sha256 = "09wxq0jxdxhci3zr7jd3zcxjkl3j0r1v00k3q8gqrg9gighh8nk2";
> +    rev = "openct-${finalAttrs.version}";
> +    hash = "sha256-YloE4YsvvYwfwmMCsEMGctApO/ujyZP/iAz21iXAnSc=";
>    };
>  
>    postPatch = ''
>      sed -i 's,$(DESTDIR),$(out),g' etc/Makefile.am

While modernizing should this be moved over to `substituteInPlace`?
