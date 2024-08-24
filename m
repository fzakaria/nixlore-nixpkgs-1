From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:38:24 +0000
Message-ID: <336899.rc1729668934@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.c4b51e02bb8d@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.c4b51e02bb8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729668934
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
> @@ -29,18 +29,18 @@ buildPythonPackage rec {
>    };
>  
>    postPatch = ''
> -    substituteInPlace tests/conftest.py inventory \
> -      --replace '/usr/bin/env' '${coreutils}/bin/env'
> +    substituteInPlace inventory \
> +      --replace-fail '/usr/bin/env' '${coreutils}/bin/env'

```suggestion
      --replace-fail '/usr/bin/env' '${lib.getExe' coreutils "env"}'
```
