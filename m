From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.terminaltexteffects: 0.10.1 -> 0.11.0
Date: Mon, 08 Jul 2024 15:03:44 +0000
Message-ID: <321471.rc1668814087@nixpkgs.nixlore.dev>
In-Reply-To: <321471.patch.7da593f5797c@nixpkgs.nixlore.dev>
References: <321471@nixpkgs.nixlore.dev> <321471.patch.7da593f5797c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321471#discussion_r1668814087
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/terminaltexteffects/default.nix b/pkgs/development/python-modules/terminaltexteffects/default.nix
> @@ -14,14 +14,17 @@ buildPythonPackage rec {
> [...]
> +    repo = "terminaltexteffects";
> +    rev = "refs/tags/release-${version}";
> +    hash = "sha256-4stpAFCNgE5gWBkL4Unpai2Lq7hnQPZSshy5vo7AU1E=";
>    };
>  
>    build-system = [ poetry-core ];
>  
> +  doCheck = false;

Why `doCheck = false;` instead of `nativeCheckInputs = [ pytestCheckHook ];`?
