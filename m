From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: skip spawn related tests
Date: Sun, 06 Jul 2025 08:00:02 +0000
Message-ID: <422871.rc2188092496@nixpkgs.nixlore.dev>
In-Reply-To: <422871.patch.b80fccf9acd5@nixpkgs.nixlore.dev>
References: <422871@nixpkgs.nixlore.dev> <422871.patch.b80fccf9acd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422871#discussion_r2188092496
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -40,20 +41,27 @@ buildPythonPackage rec {
> [...]
> -    # there (setting MPI4PY_RC_RECV_MPROBE=0) doesn't work.
> -    "test/test_util_pool.py"
> -    "demo/futures/test_futures.py"
> -  ];
>  
>    __darwinAllowLocalNetworking = true;
>  
> +  doCheck = true;

Technically this is not needed, as it is enabled by default.
