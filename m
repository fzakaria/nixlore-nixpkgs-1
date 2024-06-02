From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.py-slvs: init at 1.0.6
Date: Sun, 02 Jun 2024 23:13:41 +0000
Message-ID: <316751.rc1623669036@nixpkgs.nixlore.dev>
In-Reply-To: <316751.patch.c73d78095895@nixpkgs.nixlore.dev>
References: <316751@nixpkgs.nixlore.dev> <316751.patch.c73d78095895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316751#discussion_r1623669036
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-slvs/default.nix b/pkgs/development/python-modules/py-slvs/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "py-slvs";
> +  version = "1.0.6";
> +
> +  src = python3Packages.fetchPypi {
> +    pname = "py_slvs";
> +    version = "1.0.6";

If you're using `rec` then you can inherit the version value from the outer attrset, making the package less work to update (only 1 place to change).
```suggestion
    inherit version;
```
