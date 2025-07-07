From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Mon, 07 Jul 2025 15:53:52 +0000
Message-ID: <421313.rc2190467525@nixpkgs.nixlore.dev>
In-Reply-To: <421313.patch.5081c3fe74a1@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev> <421313.patch.5081c3fe74a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#discussion_r2190467525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruamel-yaml/default.nix b/pkgs/development/python-modules/ruamel-yaml/default.nix
> @@ -19,13 +19,20 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    # TODO: Upstream
> +    ./automagic-detect.patch
> +  ];
> +
> +  build-system = [ setuptools ];
> +  dependencies = [
> +    setuptools # pkg_resources

I cannot find the usage of this 

```
 ➜ rg pkg_resources ruamel.yaml-0.18.10/
ruamel.yaml-0.18.10/parser.py
73:# need to have full path with import, as pkg_resources tries to load parser.py in __init__.py
```

or with 0.18.14:

```
 ➜ rg pkg_resources result
result/parser.py
73:# need to have full path with import, as pkg_resources tries to load parser.py in __init__.py
```
