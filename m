From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.catboost: mark as broken
Date: Tue, 11 Feb 2025 20:55:38 +0000
Message-ID: <381085.rc1951589307@nixpkgs.nixlore.dev>
In-Reply-To: <381085.rc1951573913@nixpkgs.nixlore.dev>
References: <381085@nixpkgs.nixlore.dev> <381085.rc1951573913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381085#discussion_r1951589307
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -55,4 +55,9 @@ buildPythonPackage rec {
>    doCheck = false;
>  
>    pythonImportsCheck = [ "catboost" ];
> +
> +  meta = catboost.meta // {
> +    # Incompatible with numpy >= 2.0
> +    broken = true;

Sure, done!
