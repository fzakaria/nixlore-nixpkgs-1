From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.http-ece: 1.2.0 -> 1.2.1; modernize
Date: Wed, 31 Jul 2024 17:58:22 +0000
Message-ID: <330771.rc1698897808@nixpkgs.nixlore.dev>
In-Reply-To: <330771.patch.0c54982fa169@nixpkgs.nixlore.dev>
References: <330771@nixpkgs.nixlore.dev> <330771.patch.0c54982fa169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330771#discussion_r1698897808
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/http-ece/default.nix b/pkgs/development/python-modules/http-ece/default.nix
> @@ -2,41 +2,39 @@
> [...]
> -  doCheck = pythonOlder "3.12";
> +  dependencies = [ cryptography ];
>  
>    nativeCheckInputs = [
> -    mock
> -    nose
> +    pytestCheckHook
> +    pytest-cov

We should perhaps try the new [`pytest-cov-stub`](https://github.com/NixOS/nixpkgs/pull/328550) here to avoid wasting cycles.
