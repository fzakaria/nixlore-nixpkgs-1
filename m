From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.python-dateutil: 2.8.2 -> 2.9.0.post0
Date: Mon, 04 Mar 2024 09:45:39 +0000
Message-ID: <293096.rc1510882371@nixpkgs.nixlore.dev>
In-Reply-To: <293096.patch.571f4e3f648d@nixpkgs.nixlore.dev>
References: <293096@nixpkgs.nixlore.dev> <293096.patch.571f4e3f648d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293096#discussion_r1510882371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dateutil/default.nix b/pkgs/development/python-modules/python-dateutil/default.nix
> @@ -1,28 +1,24 @@
> [...]
> -      url = "https://github.com/dateutil/dateutil/commit/f2293200747fb03d56c6c5997bfebeabe703576f.patch";
> -      relative = "src";
> -      hash = "sha256-BVEFGV/WGUz9H/8q+l62jnyN9VDnoSR71DdL+LIkb0o=";
> -    })
> -  ];
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools_scm<8.0" "setuptools"

```suggestion
      --replace-fail "setuptools_scm<8.0" "setuptools_scm"
```
setuptools tools is already in the list.
