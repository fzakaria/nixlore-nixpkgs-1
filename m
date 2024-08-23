From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: fix darwin build
Date: Fri, 23 Aug 2024 15:29:41 +0000
Message-ID: <336786.rc1729157846@nixpkgs.nixlore.dev>
In-Reply-To: <336786.patch.380e272be17e@nixpkgs.nixlore.dev>
References: <336786@nixpkgs.nixlore.dev> <336786.patch.380e272be17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336786#discussion_r1729157846
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
> @@ -26,6 +26,10 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  build-system = [
> +    python3Packages.setuptools
> +  ];
> +
>    nativeCheckInputs = [
>      python3Packages.pytestCheckHook
>      python3Packages.setuptools

do we need setuptools in here after adding it to build-system?
