From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tlslite-ng: 0.7.6 -> 0.8.0b1-unstable-2024-06-24
Date: Sun, 14 Jul 2024 17:06:02 +0000
Message-ID: <325873.rc1677171337@nixpkgs.nixlore.dev>
In-Reply-To: <325873.rc1677168781@nixpkgs.nixlore.dev>
References: <325873@nixpkgs.nixlore.dev> <325873.rc1677168781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325873#discussion_r1677171337
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tlslite-ng/default.nix b/pkgs/development/python-modules/tlslite-ng/default.nix
> @@ -1,30 +1,37 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "tlslite-ng";
> -  version = "0.7.6";
> +  version = "0.8.0b1-unstable-2024-06-24";
>    format = "setuptools";

The setuptools format effectively calls `python setup.py bdist_wheel`, but we would like to use `python -m build` instead. If you care about the why, read [PEP517](https://peps.python.org/pep-0517/).
