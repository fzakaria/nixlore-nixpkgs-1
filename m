From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.simplekv: fix inputs
Date: Sun, 09 Mar 2025 12:41:03 +0000
Message-ID: <388393.rc1986313079@nixpkgs.nixlore.dev>
In-Reply-To: <388393.patch.ab622dada3cb@nixpkgs.nixlore.dev>
References: <388393@nixpkgs.nixlore.dev> <388393.patch.ab622dada3cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388393#discussion_r1986313079
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplekv/default.nix b/pkgs/development/python-modules/simplekv/default.nix
> @@ -26,8 +26,9 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> -  dependencies = [
> -    dulwich
> +  dependencies = [ dulwich ];

I hope I'm not nitpicking; `simplekv`'s `tox.ini` lists more [dependencies](https://github.com/mbr/simplekv/blob/48657ce36f1a85c6716a2cca4adbcb67919ef1b6/tox.ini#L18), that when missing causes their [tests to be skipped](https://github.com/mbr/simplekv/blob/48657ce36f1a85c6716a2cca4adbcb67919ef1b6/tests/test_sqlalchemy.py#L6).

Is this an appropriate time to add these dependencies (as optional-dependencies?)?
If so, I would recommend adding `pytest-xdist` to the `nativeCheckInputs`, as the tests already take quite long (5 - 6 minutes per test suite per system) to run.
