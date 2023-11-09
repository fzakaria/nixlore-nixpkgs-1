From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.labgrid: fix the build
Date: Thu, 09 Nov 2023 12:05:36 +0000
Message-ID: <266451.rc1387909471@nixpkgs.nixlore.dev>
In-Reply-To: <266451.patch.c09b2b902683@nixpkgs.nixlore.dev>
References: <266451@nixpkgs.nixlore.dev> <266451.patch.c09b2b902683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266451#discussion_r1387909471
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -32,13 +33,9 @@ buildPythonPackage rec {
> [...]
>    };
>  
> -  patches = [
> -    # Pyserial within Nixpkgs already includes the necessary fix, remove the
> -    # pyserial version check from labgrid.
> -    ./0001-serialdriver-remove-pyserial-version-check.patch
> -  ];
> +  nativeBuildInputs = [ setuptools-scm pythonRelaxDepsHook ];

```suggestion
  nativeBuildInputs = [
    setuptools
    setuptools-scm
    wheel
    pythonRelaxDepsHook
  ];
```
Could you please add `setuptools` and `wheel` explicitly?
https://github.com/labgrid-project/labgrid/blob/447f4af921143fa3abcf6785f5564f3c24aee1f9/pyproject.toml#L1-L8
