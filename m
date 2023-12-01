From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] python3.pkgs.pythonRuntimeDepsCheckHook: init
Date: Fri, 01 Dec 2023 15:43:41 +0000
Message-ID: <270457.rc1412265657@nixpkgs.nixlore.dev>
In-Reply-To: <270457.patch.3e27df97a7c8@nixpkgs.nixlore.dev>
References: <270457@nixpkgs.nixlore.dev> <270457.patch.3e27df97a7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270457#discussion_r1412265657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -52,6 +52,10 @@ buildPythonPackage rec {
>      hash = "sha256-ldBn+pdZfqnBKdYkOcG47ScH/hBgeJBeIvn1hCIBw/A=";
>    };
>  
> +  postPatch = ''
> +    sed -i '/tag_build = dev/d' setup.cfg

```suggestion
  # https://github.com/sqlalchemy/sqlalchemy/blob/rel_2_0_21/.github/workflows/create-wheels.yaml#L54-L65
    sed -i '/tag_build = dev/d' setup.cfg
```
