From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: skip spawn related tests
Date: Tue, 26 Aug 2025 19:24:45 +0000
Message-ID: <422871.rc2301928515@nixpkgs.nixlore.dev>
In-Reply-To: <422871.rc2188092496@nixpkgs.nixlore.dev>
References: <422871@nixpkgs.nixlore.dev> <422871.rc2188092496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422871#discussion_r2301928515
X-GitHub-Login: qbisi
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

doCheck is needed with a custom checkPhase.
