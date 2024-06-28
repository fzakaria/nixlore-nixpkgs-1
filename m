From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haystack-ai: init at 2.2.3, remove farm-haystack
Date: Fri, 28 Jun 2024 01:19:20 +0000
Message-ID: <322625.rc1657985142@nixpkgs.nixlore.dev>
In-Reply-To: <322625.patch.368f4c41f80c@nixpkgs.nixlore.dev>
References: <322625@nixpkgs.nixlore.dev> <322625.patch.368f4c41f80c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322625#discussion_r1657985142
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

The python module does not allow such flags.
This is because it causes unnecessary rebuilds and is uncontrollable by downstream packages.
This package does not need to provide anything, and users should add any backend they want to their environment.
