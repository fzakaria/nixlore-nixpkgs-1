From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haystack-ai: init at 2.2.3, remove farm-haystack
Date: Fri, 28 Jun 2024 07:15:20 +0000
Message-ID: <322625.rc1658265993@nixpkgs.nixlore.dev>
In-Reply-To: <322625.rc1657985142@nixpkgs.nixlore.dev>
References: <322625@nixpkgs.nixlore.dev> <322625.rc1657985142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322625#discussion_r1658265993
X-GitHub-Login: edwtjo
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

What do you mean, there are other python modules using `withFlag` or `enableFlag` in the tree. Do you believe it is preferable to do `overrideAttrs` to manipulate `propagatedBuildInputs` in your python environment, instead of regular `override`. To me that seems like more work, or is this now some policy in nixpkgs to which I'm unaware?
