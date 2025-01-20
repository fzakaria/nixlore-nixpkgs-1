From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygame-sdl2: 2.1.0 -> 8.3.1.24090601; modernize derivation
Date: Mon, 20 Jan 2025 13:00:58 +0000
Message-ID: <374642.rc1922370988@nixpkgs.nixlore.dev>
In-Reply-To: <374642.rc1921613627@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev> <374642.rc1921613627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642#discussion_r1922370988
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame-sdl2/default.nix b/pkgs/development/python-modules/pygame-sdl2/default.nix
> @@ -1,68 +1,61 @@
> [...]
> -  version = "2.1.0";
> -  renpy_version = renpy.base_version;
> -in
>  
> -buildPythonPackage {
> -  inherit pname version;
> -  name = "${pname}-${version}-${renpy_version}";
> +python3.pkgs.buildPythonPackage rec {

Why would that be the norm?
If it's just `buildPythonPackage` and I do:
$ nix-build -E 'with import /home/nixpkgs {}; callPackage ./default.nix {}'
I get this error:

       … while calling the 'abort' builtin
         at /home/nixpkgs/lib/customisation.nix:310:7:
          309|     else
          310|       abort "lib.customisation.callPackageWith: ${error}";
             |       ^
          311|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "buildPythonPackage" at /home/nixpkgs/pkgs/development/python-modules/pygame-sdl2/default.nix:12'

When it's `python3.pkgs.buildPythonPackage`, it just builds.
Besides, `buildPythonPackage` is just a part of `python3.pkgs` just as `cython_0`  `setuptools` and `wheel`.

I don't have to do: $ nix-build -E 'with import /home/nixpkgs {}; callPackage ./default.nix { buildPythonPackage = python3.pkgs.buildPythonPackage; cython_0 = python3.pkgs.cython_0; isPy27 = python2.isPy27; setuptools = python3.pkgs.setuptools; }'
