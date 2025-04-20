From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sun, 20 Apr 2025 23:19:50 +0000
Message-ID: <400088.rc2051830474@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2051585992@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2051585992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2051830474
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chasemapper/package.nix b/pkgs/by-name/ch/chasemapper/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace horusmapper.py \
> +      --replace-fail '#!/usr/bin/env python2.7' '#!${customPython}/bin/python3'
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp horusmapper.py $out/bin/chasemapper.py

I am wondering if it would be sensible to put everything into a non-bin folder and then just have a single line bash script at `$out/bin/chasemapper` that calls the python file in the non-bin folder. Would that make sense?
