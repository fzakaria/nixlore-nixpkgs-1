From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygame-sdl2: 2.1.0 -> 8.3.1.24090601; modernize derivation
Date: Mon, 03 Feb 2025 14:39:29 +0000
Message-ID: <374642.rc1939492632@nixpkgs.nixlore.dev>
In-Reply-To: <374642.rc1938345295@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev> <374642.rc1938345295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642#discussion_r1939492632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame-sdl2/default.nix b/pkgs/development/python-modules/pygame-sdl2/default.nix
> @@ -1,68 +1,64 @@
> [...]
> +    SDL2_ttf
>    ];
>  
> -  doCheck = isPy27; # python3 tests are non-functional
> +  doCheck = true;
> +
> +  preBuild = ''
> +    sed -i "s/2.1.0/${version}/" setup.py

Also it has --replace-fail and fails if the string no longer matches. This is a big advantage when doing updates so that old replaces are either updated or removed.
