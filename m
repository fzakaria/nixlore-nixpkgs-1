From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sat, 19 Apr 2025 14:29:55 +0000
Message-ID: <400088.rc2051493979@nixpkgs.nixlore.dev>
In-Reply-To: <400088.patch.cb351d7849ad@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.patch.cb351d7849ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2051493979
X-GitHub-Login: scd31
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

Is this okay or is there a better way to do this?
