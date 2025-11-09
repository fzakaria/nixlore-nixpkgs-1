From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Sun, 09 Nov 2025 04:59:48 +0000
Message-ID: <415184.rc2507606902@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2507606902
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  ];
> +
> +  optional-dependencies.snappy-15-knots = [ snappy-15-knots ];
> +
> +  env.SNAPPY_ALWAYS_BUILD_CYOPENGL = "True";
> +
> +  postInstall = ''
> +    cp -r freedesktop/share $out/

```suggestion
    mkdir -p $out/share
    cp -r freedesktop/share/{applications,icons} $out/share
```
The `freedesktop/share` directory contains a README we probably don't want to include.
