From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Sun, 09 Mar 2025 15:43:09 +0000
Message-ID: <385356.rc1986353692@nixpkgs.nixlore.dev>
In-Reply-To: <385356.rc1986349246@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev> <385356.rc1986349246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#discussion_r1986353692
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
> @@ -13,26 +13,38 @@
> [...]
>  
> -  propagatedBuildInputs = with python3Packages; [
> +  # One would expect setuptools should be part of the build-system
> +  # but doing this breaks vpn-slice from starting correctly
> +  # to test, call the built `vpn-slice` without arguments,
> +  # it should fail because it cannot write to /etc/hosts (good)
> +  # not with the package `distutils` missing (it internally falls
> +  # back from setuptools to distutils if setuptools is missing)

It was already removed in python 3.12

> distutils — Building and installing Python modules
> Deprecated since version 3.10, removed in version 3.12.

See https://docs.python.org/3.12/library/distutils.html#module-distutils
