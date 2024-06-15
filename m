From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Sat, 15 Jun 2024 09:53:26 +0000
Message-ID: <311198.rc1640969003@nixpkgs.nixlore.dev>
In-Reply-To: <311198.patch.10e9deb7982f@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.patch.10e9deb7982f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1640969003
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -1,14 +1,14 @@
> [...]
>    setuptools,
>    pkgs,
> -  python,
> -  pythonOlder,
>  }:
>  
> -buildPythonPackage rec {
> +python3Packages.buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```
*(And also do the relevant change in the top attrset)*

`python3Packages` only ever has to be used when dealing with packages outside of the `python-modules` directory. Inside the directory, the top attrset's values are also populated by `python3Packages`'s values.

*Also, even if you wanted to do this, you'd have to use `pythonPackages`, since, it turns out `python3Packages` is always an alias to `python311Packages`.*
