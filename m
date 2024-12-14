From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pot: 0.9.4 -> 0.9.5
Date: Sat, 14 Dec 2024 00:20:42 +0000
Message-ID: <357577.rc1884672822@nixpkgs.nixlore.dev>
In-Reply-To: <357577.patch.a96246bf59ec@nixpkgs.nixlore.dev>
References: <357577@nixpkgs.nixlore.dev> <357577.patch.a96246bf59ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357577#discussion_r1884672822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pot/default.nix b/pkgs/development/python-modules/pot/default.nix
> @@ -81,18 +86,20 @@ buildPythonPackage rec {
> [...]
> -    # we don't need setup.py to find the macos sdk for us
> -    sed -i '/sdk_path/d' setup.py
> -  '';
> +      # we don't need setup.py to find the macos sdk for us
> +      sed -i '/sdk_path/d' setup.py
> +    ''
> +    + lib.optionalString isNumpy_1 ''
> +      substituteInPlace pyproject.toml \

Can't we use relaxDeps for this?
