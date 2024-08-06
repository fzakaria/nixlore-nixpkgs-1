From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] [python-updates] Various updates, setuptools stabilization
Date: Tue, 06 Aug 2024 11:58:56 +0000
Message-ID: <332685.rc1705410641@nixpkgs.nixlore.dev>
In-Reply-To: <332685.patch.c4a5a7dd972e@nixpkgs.nixlore.dev>
References: <332685@nixpkgs.nixlore.dev> <332685.patch.c4a5a7dd972e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332685#discussion_r1705410641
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
      --replace-fail assertEquals assertEqual
```
