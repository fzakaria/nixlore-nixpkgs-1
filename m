From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyqt5-sip: 12.15.0 -> 12.17.0
Date: Mon, 17 Mar 2025 06:37:17 +0000
Message-ID: <389540.rc1998032688@nixpkgs.nixlore.dev>
In-Reply-To: <389540.rc1997703406@nixpkgs.nixlore.dev>
References: <389540@nixpkgs.nixlore.dev> <389540.rc1997703406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389540#discussion_r1998032688
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/sip.nix b/pkgs/development/python-modules/pyqt/sip.nix
> @@ -7,12 +7,12 @@
> [...]
>  buildPythonPackage rec {
>    pname = "pyqt5-sip";
> -  version = "12.15.0";
> +  version = "12.17.0";
>  
>    src = fetchPypi {
> -    pname = "PyQt5_sip";
> +    pname = "pyqt5_sip";

`PyQt5_sip` -> `pyqt5_sip` is just change in `fetchPypi` function. Doesn't have impact on package name.

I can build the package using the same attribute name in master branch and in this PR branch as well

master branch
```
nix-build -A python3Packages.pyqt5-sip
/nix/store/q9f5m41lzrkbybjjvxcvbp4nv152nhb7-python3.12-pyqt5-sip-12.15.0
```

PR branch
```
nix-build -A python3Packages.pyqt5-sip
/nix/store/i80s33065sfglnqivm4k7qcrigr6x271-python3.12-pyqt5-sip-12.17.0
```
