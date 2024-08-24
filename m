From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:36:18 +0000
Message-ID: <336899.rc1729667968@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.17ee29bd65f6@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.17ee29bd65f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729667968
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yowsup/default.nix b/pkgs/development/python-modules/yowsup/default.nix
> @@ -31,13 +32,15 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "argparse" "" \
> -      --replace "==" ">=" \
> +      --replace-fail "argparse" "" \
> +      --replace-fail "==" ">=" \

```suggestion
  pythonRelaxDeps = true;

  pythonRemoveDeps = [ "argparse" ];
```
