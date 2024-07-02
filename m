From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haystack-ai: init at 2.2.3, remove farm-haystack
Date: Tue, 02 Jul 2024 14:51:33 +0000
Message-ID: <322625.rc1662687599@nixpkgs.nixlore.dev>
In-Reply-To: <322625.rc1657985142@nixpkgs.nixlore.dev>
References: <322625@nixpkgs.nixlore.dev> <322625.rc1657985142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322625#discussion_r1662687599
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/haystack-ai/default.nix b/pkgs/development/python-modules/haystack-ai/default.nix
> @@ -1,11 +1,19 @@
> [...]
> -  fetchFromGitHub,
> +  fetchPypi,
>    pythonRelaxDepsHook,
> +
> +  # Feature flags
> +  withJax ? false,
> +  withTorch ? true,
> +  withTensorflow ? false,

> there are other python modules using withFlag or enableFlag in the tree.

They are used as applications or are old or have not received proper review.

> Do you believe it is preferable to do overrideAttrs to manipulate propagatedBuildInputs in your python environment, instead of regular override.

We have a function called `overridePythonAttrs` that is used to properly handle dependencies.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#overriding-python-packages-overriding-python-packages

For this package, you don't even need overridePythonAttrs, just add the necessary backends to your python environment.
