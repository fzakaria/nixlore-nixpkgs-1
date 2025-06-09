From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 09 Jun 2025 11:23:36 +0000
Message-ID: <415184.rc2135546951@nixpkgs.nixlore.dev>
In-Reply-To: <415184.rc2135043383@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.rc2135043383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2135546951
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail "/usr/include/GL" "${libGL.dev}/include/GL" \
> +      --replace-fail "'python/doc'" "\"$out/${python.sitePackages}/snappy/doc\""
> +    substituteInPlace python/app_menus.py \
> +      --replace-fail "sys.platform.startswith('linux')" "False"

This is to prevent the documentation files from being copied to `~/Downloads`,which was done for ubuntu-specific reasons.
