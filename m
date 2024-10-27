From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grpc: 1.62.1 -> 1.67.0
Date: Sun, 27 Oct 2024 15:04:41 +0000
Message-ID: <350432.rc1818119983@nixpkgs.nixlore.dev>
In-Reply-To: <350432.patch.da16a24f0aff@nixpkgs.nixlore.dev>
References: <350432@nixpkgs.nixlore.dev> <350432.patch.da16a24f0aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350432#discussion_r1818119983
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
> @@ -2,24 +2,24 @@
> [...]
> -  version = "1.66.2";
> +  version = "1.67.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
>  
>    src = fetchPypi {
>      inherit pname version;

This didn't update the hash for `grpcio` and thus I am getting:

```
error: hash mismatch in fixed-output derivation '/nix/store/vdhziy181llx523mhjp3r7dpc5viyhlk-grpcio-1.67.0.tar.gz.drv':
        likely URL: mirror://pypi/g/grpcio/grpcio-1.67.0.tar.gz
         specified: sha256-VjWIxYe3XDS5KLxChUjlsA6jjEaXIYGk2Ldbp+PyQjE=
            got:    sha256-4JCyVT4Noch1RJyOdQc91EFd1xyb3mpAYkD99MDuRnw=
```
