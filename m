From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-ocl: init at 0.2.0
Date: Sat, 19 Oct 2024 23:56:03 +0000
Message-ID: <349547.rc1807519643@nixpkgs.nixlore.dev>
In-Reply-To: <349547.rc1806725317@nixpkgs.nixlore.dev>
References: <349547@nixpkgs.nixlore.dev> <349547.rc1806725317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349547#discussion_r1807519643
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-ocl/default.nix b/pkgs/development/python-modules/pytorch-ocl/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  cmake,
> +  torch,
> +  ocl-icd,
> +  opencl-clhpp,
> +  sqlite,
> +  python,
> +}:
> +buildPythonPackage rec {

Looks like it doesn't work with `buildPythonPackage`: https://gist.github.com/GrahamcOfBorg/c420f0af916990df0933712df3fb2775 (`error: value is a function while a set was expected`). Will revert that change now.

Hope it still can be nicely overridden when someone needs it. Didn't have any issues overriding packages built with `buildPythonPackage rec...` so far, though.
