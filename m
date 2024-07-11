From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scalene: fix build on Linux and Darwin
Date: Thu, 11 Jul 2024 03:56:13 +0000
Message-ID: <326169.rc1673366086@nixpkgs.nixlore.dev>
In-Reply-To: <326169.patch.f08d1e080da1@nixpkgs.nixlore.dev>
References: <326169@nixpkgs.nixlore.dev> <326169.patch.f08d1e080da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326169#discussion_r1673366086
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -37,12 +40,20 @@ buildPythonPackage rec {
> [...]
> +  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    nvidia-ml-py # only avilable on linux. Scalene only loads this there.
>    ];
>  
>    __darwinAllowLocalNetworking = true;
>  
> +  # NOTE: Remove on next release
> +  patches = [

Let's use [`pythonRemoveDeps`](https://nixos.org/manual/nixpkgs/unstable/#using-pythonrelaxdepshook) if possible rather than patching
