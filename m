From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible_2_16: fix build, ansible_2_17: use correct version
Date: Fri, 14 Feb 2025 15:39:39 +0000
Message-ID: <381523.rc1956343272@nixpkgs.nixlore.dev>
In-Reply-To: <381523.rc1956285480@nixpkgs.nixlore.dev>
References: <381523@nixpkgs.nixlore.dev> <381523.rc1956285480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381523#discussion_r1956343272
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
> @@ -49,8 +49,14 @@ buildPythonPackage rec {
> 
>      patchShebangs --build packaging/cli-doc/build.py
> 
> -    substituteInPlace pyproject.toml \
> -      --replace-fail "setuptools >= 66.1.0, <= 75.6.0" setuptools
> +    SETUPTOOLS_PATTERN='"setuptools[0-9 <>=.,]+"'
> +    PYPROJECT=$(cat pyproject.toml)
> +    if [[ "$PYPROJECT" =~ $SETUPTOOLS_PATTERN ]]; then

using pythonRelaxDepsHook now
