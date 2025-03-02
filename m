From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urlmatch: init at 1.0.0
Date: Sun, 02 Mar 2025 00:39:40 +0000
Message-ID: <384439.rc1976515522@nixpkgs.nixlore.dev>
In-Reply-To: <384439.rc1976485605@nixpkgs.nixlore.dev>
References: <384439@nixpkgs.nixlore.dev> <384439.rc1976485605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384439#discussion_r1976515522
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urlmatch/default.nix b/pkgs/development/python-modules/urlmatch/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "urlmatch" ];
> +

Yes, ok...
Maybe just explicitly add:
```nix
# The only test fails with:
#  ImportError: cannot import name 'BadMatchPattern' from 'urlmatch' (/private/tmp/nix-build-python3.12-urlmatch-1.0.0.drv-0/source/urlmatch/__init__.py)
doCheck = false;
```
