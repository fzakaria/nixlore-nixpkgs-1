From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python312Packages.setuptools: 70.0.0 -> 72.1.0
Date: Tue, 30 Jul 2024 16:03:29 +0000
Message-ID: <331098.rc1697219194@nixpkgs.nixlore.dev>
In-Reply-To: <331098.patch.85a12c1c27ee@nixpkgs.nixlore.dev>
References: <331098@nixpkgs.nixlore.dev> <331098.patch.85a12c1c27ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331098#discussion_r1697219194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
> @@ -23,6 +23,8 @@ buildPythonPackage rec {
>        --replace 'library_dirs=library_dirs' 'library_dirs=[dir.decode("utf-8") for dir in library_dirs]' \
>        --replace 'include_dirs=include_dirs' 'include_dirs=[dir.decode("utf-8") for dir in include_dirs]' \
>        --replace 'runtime_library_dirs=runtime_lib_dirs' 'runtime_library_dirs=[dir.decode("utf-8") for dir in runtime_lib_dirs]'
> +    substituteInPlace test/test-cdtext.py \
> +      --replace assertEquals assertEqual

```suggestion
      --replace-fail 'library_dirs=library_dirs' 'library_dirs=[dir.decode("utf-8") for dir in library_dirs]' \
      --replace-fail 'include_dirs=include_dirs' 'include_dirs=[dir.decode("utf-8") for dir in include_dirs]' \
      --replace-fail 'runtime_library_dirs=runtime_lib_dirs' 'runtime_library_dirs=[dir.decode("utf-8") for dir in runtime_lib_dirs]'
    substituteInPlace test/test-cdtext.py \
      --replace-fail assertEquals assertEqual
```
