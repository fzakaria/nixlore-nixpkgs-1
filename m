From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rio-tiler: init at 6.6.1
Date: Tue, 21 May 2024 14:10:40 +0000
Message-ID: <312708.rc1608406997@nixpkgs.nixlore.dev>
In-Reply-To: <312708.rc1608215808@nixpkgs.nixlore.dev>
References: <312708@nixpkgs.nixlore.dev> <312708.rc1608215808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312708#discussion_r1608406997
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/color-operations/default.nix b/pkgs/development/python-modules/color-operations/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-KsrgilcNK2ufPKrhtGdf8mdlFzhsHB2jHN+WDlZqabc=";
> +  };
> +
> +  nativeBuildInputs = [ cython setuptools ];
> +
> +  propagatedBuildInputs = [ oldest-supported-numpy ];
> +
> +  doCheck = false;

Tests failed on import:
```sh
E   ModuleNotFoundError: No module named 'color_operations.colorspace'
```
That's because `colorspace.cpython-311-darwin.so` is platform specific. I'm not sure how to fix it right now.
