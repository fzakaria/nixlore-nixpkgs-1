From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nix-prefetch-github: v7.0.0 -> v7.1.0
Date: Thu, 15 Feb 2024 19:53:22 +0000
Message-ID: <289125.rc1491570477@nixpkgs.nixlore.dev>
In-Reply-To: <289125.patch.d1ee8af620dd@nixpkgs.nixlore.dev>
References: <289125@nixpkgs.nixlore.dev> <289125.patch.d1ee8af620dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289125#discussion_r1491570477
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-prefetch-github/default.nix b/pkgs/development/python-modules/nix-prefetch-github/default.nix
> @@ -5,23 +5,31 @@
> [...]
> +, parameterized
>  }:
>  
>  buildPythonPackage rec {
>    pname = "nix-prefetch-github";
> -  version = "7.0.0";
> +  version = "7.1.0";
>    format = "setuptools";

While this still works, this was deprecated in favor of `pyproject = true` (see https://github.com/NixOS/nixpkgs/pull/254136).

Yes, you can set `pyproject = true` even if your package itself doesn't use `pyproject` since it will fallback to use `setuptools` (you will need to add `setuptools` to `nativeBuildInputs` though).
