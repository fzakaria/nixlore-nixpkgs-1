From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openct: unbreak, modernize
Date: Tue, 08 Apr 2025 02:11:34 +0000
Message-ID: <396964.rc2032266596@nixpkgs.nixlore.dev>
In-Reply-To: <396964.rc2032264315@nixpkgs.nixlore.dev>
References: <396964@nixpkgs.nixlore.dev> <396964.rc2032264315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396964#discussion_r2032266596
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openct/package.nix b/pkgs/by-name/op/openct/package.nix
> @@ -10,21 +10,23 @@
> [...]
> +    hash = "sha256-YloE4YsvvYwfwmMCsEMGctApO/ujyZP/iAz21iXAnSc=";
>    };
>  
>    postPatch = ''
>      sed -i 's,$(DESTDIR),$(out),g' etc/Makefile.am
>    '';
>  
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";

Ah fantastic, needs changed retracted then :) running through nixpkgs-review now
