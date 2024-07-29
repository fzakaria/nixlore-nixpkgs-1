From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.isbnlib: drop nose dependency; modernize
Date: Mon, 29 Jul 2024 13:42:00 +0000
Message-ID: <330773.rc1695266284@nixpkgs.nixlore.dev>
In-Reply-To: <330773.patch.d554eb04425a@nixpkgs.nixlore.dev>
References: <330773@nixpkgs.nixlore.dev> <330773.patch.d554eb04425a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330773#discussion_r1695266284
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isbnlib/default.nix b/pkgs/development/python-modules/isbnlib/default.nix
> @@ -1,31 +1,55 @@
> [...]
>  
> +  build-system = [ setuptools ];
> +
>    nativeCheckInputs = [
> -    nose
> -    coverage
> +    pytestCheckHook
> +    pytest-cov

Please patch out addopts instead.
