From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycparser: fix test failures
Date: Wed, 25 Dec 2024 00:52:42 +0000
Message-ID: <358147.rc1897018923@nixpkgs.nixlore.dev>
In-Reply-To: <358147.rc1894641705@nixpkgs.nixlore.dev>
References: <358147@nixpkgs.nixlore.dev> <358147.rc1894641705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358147#discussion_r1897018923
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycparser/default.nix b/pkgs/development/python-modules/pycparser/default.nix
> @@ -17,11 +18,22 @@ buildPythonPackage rec {
> [...]
>    build-system = [ setuptools ];
>  
> -  nativeCheckInputs = [ unittestCheckHook ];
>    disabled = pythonOlder "3.8";
>  
> +  nativeCheckInputs = [
> +    unittestCheckHook
> +    gcc

You are right, indeed.
