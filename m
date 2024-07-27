From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pysrt: drop nose dependency
Date: Sat, 27 Jul 2024 19:05:10 +0000
Message-ID: <330441.rc1694005007@nixpkgs.nixlore.dev>
In-Reply-To: <330441.patch.9e330e9464f7@nixpkgs.nixlore.dev>
References: <330441@nixpkgs.nixlore.dev> <330441.patch.9e330e9464f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330441#discussion_r1694005007
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysrt/default.nix b/pkgs/development/python-modules/pysrt/default.nix
> @@ -18,10 +19,8 @@ buildPythonPackage rec {
> [...]
>    };
>  
> -  nativeCheckInputs = [ nose ];
> -  checkPhase = ''
> -    nosetests -v
> -  '';
> +  build-system = [ setuptools ];
> +  dependencies = [ pytestCheckHook ];

```suggestion

  nativeCheckInputs = [ pytestCheckHook ];
```
