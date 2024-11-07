From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.terminaltables3: init at 4.0.0
Date: Thu, 07 Nov 2024 16:08:36 +0000
Message-ID: <353928.rc1832950821@nixpkgs.nixlore.dev>
In-Reply-To: <353928.patch.0000a5db7fe4@nixpkgs.nixlore.dev>
References: <353928@nixpkgs.nixlore.dev> <353928.patch.0000a5db7fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353928#discussion_r1832950821
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/terminaltables3/default.nix b/pkgs/development/python-modules/terminaltables3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  poetry-core,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "terminaltables3";
> +  version = "4.0.0";
> +  pyproject = true;

According to https://pypi.org/project/terminaltables3/ the package requires Python >= 3.8, so let's disable older python versions:
```suggestion
  pyproject = true;
  disabled = pythonOlder "3.8";
```
