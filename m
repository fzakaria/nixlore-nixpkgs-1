From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.pyopencl: try to enable tests
Date: Thu, 29 Aug 2024 12:32:39 +0000
Message-ID: <337923.rc1736116319@nixpkgs.nixlore.dev>
In-Reply-To: <337923.rc1734680046@nixpkgs.nixlore.dev>
References: <337923@nixpkgs.nixlore.dev> <337923.rc1734680046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337923#discussion_r1736116319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
> @@ -71,10 +71,11 @@ buildPythonPackage rec {
>      rm -rf pyopencl
>    '';
>  
> -  # gcc: error: pygpu_language_opencl.cpp: No such file or directory
> -  doCheck = false;
> -
> -  pythonImportsCheck = [ "pyopencl" ];
> +  pythonImportsCheck = [

Is it the preBuild which deletes the files?

That depends probably on setuptools and the metadata in pyproject.toml and which directories contain a __init__.py file.
