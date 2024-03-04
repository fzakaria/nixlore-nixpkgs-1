From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Mon, 04 Mar 2024 02:31:13 +0000
Message-ID: <293135.rc1510523510@nixpkgs.nixlore.dev>
In-Reply-To: <293135.patch.fe0f5b9b95dc@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev> <293135.patch.fe0f5b9b95dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#discussion_r1510523510
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -150,6 +153,11 @@ let
>      ];
>  
>      preConfigure = ''
> +      # Otherwise, the contrib/pyzfs Makefile will attempt to install into the
> +      # site-packages in the Python interpreter's derivation:
> +      export PYTHON_SITE_PKG="$out/lib/${python3.libPrefix}/site-packages"

```suggestion
      export PYTHON_SITE_PKG="$out/${python3.sitePackages}"
```
