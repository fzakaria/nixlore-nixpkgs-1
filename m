From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.python-ldap: disable on python 3.12
Date: Fri, 10 May 2024 07:28:13 +0000
Message-ID: <310413.rc1596376261@nixpkgs.nixlore.dev>
In-Reply-To: <310413.patch.434b5073fa32@nixpkgs.nixlore.dev>
References: <310413@nixpkgs.nixlore.dev> <310413.patch.434b5073fa32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310413#discussion_r1596376261
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
> @@ -72,5 +70,7 @@ buildPythonPackage rec {
>      downloadPage = "https://github.com/python-ldap/python-ldap";
>      homepage = "https://www.python-ldap.org/";
>      license = licenses.psfl;
> +    # requires distutils
> +    broken = pythonAtLeast "3.12";

We generally use `disabled` in the build function for Python.
