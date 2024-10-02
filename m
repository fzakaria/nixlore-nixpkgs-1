From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python312Packages.pymatgen:_2024.7.18_=E2=86=92?= =?utf-8?q?_2024.9.17.1?=
Date: Wed, 02 Oct 2024 10:01:15 +0000
Message-ID: <345897.rc1784218166@nixpkgs.nixlore.dev>
In-Reply-To: <345897.patch.611a81b5f916@nixpkgs.nixlore.dev>
References: <345897@nixpkgs.nixlore.dev> <345897.patch.611a81b5f916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345897#discussion_r1784218166
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
> @@ -40,9 +40,14 @@ buildPythonPackage rec {
> [...]
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-LL3cZO3LkmBuGGcO7dhO2Wtgqx9nxLureFpC8EqvS3M";
> +    hash = "sha256-o76bGItldcLfgZ5KDw2uL0GJvyljQJEwISR0topVR44=";
>    };
>  
> +  prePatch = ''
> +    # Upstream switched to building against numpy2 but should still be compatible with numpy1
> +    substituteInPlace pyproject.toml --replace "numpy>=2.1.0" "numpy>=1.26.0"

```suggestion
    substituteInPlace pyproject.toml --replace-fail "numpy>=2.1.0" "numpy>=1.26.0"
```
