From: "RomeoV" <RomeoV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlflow: change `propagatedBuildInputs` to `dependencies`
Date: Thu, 08 Aug 2024 11:36:22 +0000
Message-ID: <332832.rc1709288882@nixpkgs.nixlore.dev>
In-Reply-To: <332832.rc1709285187@nixpkgs.nixlore.dev>
References: <332832@nixpkgs.nixlore.dev> <332832.rc1709285187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332832#discussion_r1709288882
X-GitHub-Login: RomeoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
> @@ -54,14 +54,15 @@ buildPythonPackage rec {
>    # Remove currently broken dependency `shap`, a model explainability package.
>    # This seems quite unprincipled especially with tests not being enabled,
>    # but not mlflow has a 'skinny' install option which does not require `shap`.
> +  build-system = [ setuptools ];

Good catch. resolved.
