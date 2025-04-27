From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sun, 27 Apr 2025 19:02:31 +0000
Message-ID: <400088.rc2062700263@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2051585992@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2051585992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2062700263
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

Alright this is what I decided to do ^ figured putting everything in `bin` was hacky
