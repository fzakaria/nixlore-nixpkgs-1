From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Sat, 25 Oct 2025 19:47:05 +0000
Message-ID: <415184.rc2463012536@nixpkgs.nixlore.dev>
In-Reply-To: <415184.rc2314473904@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.rc2314473904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2463012536
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +  optional-dependencies.snappy-15-knots = [ snappy-15-knots ];
> +
> +  env.SNAPPY_ALWAYS_BUILD_CYOPENGL = "True";
> +
> +  postInstall = ''
> +    cp -r freedesktop/share $out/
> +  '';
> +

@noiioiu I was wondering if you had a chance to look at this change? I think it is preferable to [patching `app_menus.py` directly](https://github.com/NixOS/nixpkgs/pull/415184/files#r2314470460) (which I realize I suggested...)
