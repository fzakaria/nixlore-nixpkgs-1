From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygame-sdl2: 2.1.0 -> 8.3.1.24090601; modernize derivation
Date: Mon, 03 Feb 2025 11:35:57 +0000
Message-ID: <374642.rc1939232890@nixpkgs.nixlore.dev>
In-Reply-To: <374642.rc1938345295@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev> <374642.rc1938345295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642#discussion_r1939232890
X-GitHub-Login: 7c6f434c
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

> has a lot more capability

Well, exactly for that reason, in the sense that `substituteInPlace` is doing a more restricted thing with clear impossibility of doing something more complicated than it looks like.
