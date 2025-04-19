From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sat, 19 Apr 2025 21:40:11 +0000
Message-ID: <400088.rc2051585627@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2051493979@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2051493979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2051585627
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chasemapper/package.nix b/pkgs/by-name/ch/chasemapper/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace horusmapper.py \
> +      --replace-fail '#!/usr/bin/env python2.7' '#!${customPython}/bin/python3'
> +  '';
> +
> +  installPhase = ''

using install and installBin here would be better
