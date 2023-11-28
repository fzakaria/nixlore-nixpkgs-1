From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.38.0 -> 1.40.0
Date: Tue, 28 Nov 2023 16:35:26 +0000
Message-ID: <269658.rc1408060945@nixpkgs.nixlore.dev>
In-Reply-To: <269658.rc1407978500@nixpkgs.nixlore.dev>
References: <269658@nixpkgs.nixlore.dev> <269658.rc1407978500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269658#discussion_r1408060945
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -46,10 +46,13 @@ buildPythonPackage rec {
> [...]
> -      --replace "greenlet==2.0.1" "greenlet>=2.0.1" \
> -      --replace "pyee==8.1.0" "pyee>=8.1.0" \
> -      --replace "setuptools-scm==7.0.5" "setuptools-scm>=7.0.5" \
> -      --replace "wheel==0.38.1" "wheel>=0.37.1"
> +      --replace "greenlet==3.0.1" "greenlet>=3.0.1" \
> +      --replace "pyee==11.0.1" "pyee>=11.0.1" \
> +      --replace "setuptools-scm==8.0.4" "setuptools-scm" \
> +      --replace "wheel==0.41.2" "wheel"

Please correct me if I am wrong, but I believe that I could do so only for greenlet and pyee as pythonRelaxDepsHook only affects the built wheels Requires-Dist, but setup.py defines the other two in setup_requires.

And it gets worse with pyproject = true, as upstream [abuses build-system.requires](https://github.com/microsoft/playwright-python/blob/85df32c24e4d887f65fa0f1421d3d90c716fd90a/pyproject.toml#L2) there which is also unaffected by pythonRelaxDepsHook. I am patching this out in the latest iteration. Fixing this upstream would probably be ideal but I don't feel like finding out whether signing microsofts CLA linked in Contributing.md is required for such a change ;)
