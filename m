From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlx: upgrade and fix build
Date: Sun, 22 Dec 2024 08:26:41 +0000
Message-ID: <367011.rc1894839195@nixpkgs.nixlore.dev>
In-Reply-To: <367011.rc1894663808@nixpkgs.nixlore.dev>
References: <367011@nixpkgs.nixlore.dev> <367011.rc1894663808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367011#discussion_r1894839195
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -25,29 +28,31 @@ let
> [...]
> +    rev = "10.2.1";
> +    hash = "sha256-pEltGLAHLZ3xypD/Ur4dWPWJ9BGVXwqQyKcDWVmC3co=";
> +  };
>  in
>  buildPythonPackage rec {
>    pname = "mlx";
> -  version = "0.18.0";
> +  version = "0.21.1";

> @doronbehar AFAIK ofborg does not use the commit message to determine the rebuilds, but it calculates the rebuild based on the diff in the nix code (correct me if I am wrong).

Nowadays GitHub actions are responsible for detecting the changed packages of a PR by examining the output paths of all packages with and without the PR. However ofborg is also capable of detecting packages that are directly changed by a package, according to the commits' messages' prefixes. See [this](https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building). Hopefully, GitHub actions based CI will do that as well, see:

- https://github.com/NixOS/nixpkgs/issues/355847
