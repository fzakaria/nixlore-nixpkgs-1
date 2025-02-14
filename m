From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible_2_16: fix build, ansible_2_17: use correct version
Date: Fri, 14 Feb 2025 15:00:05 +0000
Message-ID: <381523.rc1956285480@nixpkgs.nixlore.dev>
In-Reply-To: <381523.patch.429299c5705e@nixpkgs.nixlore.dev>
References: <381523@nixpkgs.nixlore.dev> <381523.patch.429299c5705e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381523#discussion_r1956285480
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

I know this is horrible but the sed variant of this is even uglier, so I suppose this is the best that it gets

I can also make this simpler by removing the part that makes it fail when the regex isn't found but that's not a good idea i think
