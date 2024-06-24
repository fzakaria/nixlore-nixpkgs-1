From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.flask-simpleldap: init at 2.0.0
Date: Mon, 24 Jun 2024 21:57:46 +0000
Message-ID: <293002.rc1651688645@nixpkgs.nixlore.dev>
In-Reply-To: <293002.rc1651500304@nixpkgs.nixlore.dev>
References: <293002@nixpkgs.nixlore.dev> <293002.rc1651500304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293002#discussion_r1651688645
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-simpleldap/default.nix b/pkgs/development/python-modules/flask-simpleldap/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, flask
> +, python-ldap
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "flask-simpleldap";
> +  version = "1.4.0";
> +  format = "setuptools";

Even if the project only has `setup.py`, I guess it's still better to use `pyproject`. Since python installer gives out warnings of setuptools deprecation. And in future will fail to build on newer versions of python.

While [pypa/build](https://github.com/pypa/build) which is used when `pyproject = true;` has a default values for `pyproject.toml` if it's not present and will handle legacy package correctly.
