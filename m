From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mpi4py: disable failing tests with mpich
Date: Tue, 15 Apr 2025 17:47:46 +0000
Message-ID: <398920.rc2045162923@nixpkgs.nixlore.dev>
In-Reply-To: <398920.patch.fdf3ff025124@nixpkgs.nixlore.dev>
References: <398920@nixpkgs.nixlore.dev> <398920.patch.fdf3ff025124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398920#discussion_r2045162923
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -36,12 +36,18 @@ buildPythonPackage rec {
> [...]
>      pytestCheckHook
>      mpiCheckPhaseHook
>    ];
> +  disabledTestPaths = lib.optionals (mpi.pname == "mpich") [
> +    # These tests from some reason cause pytest to crash, and therefor it is
> +    # hard to debug them. Upstream mentions these tests to raise issues in
> +    # https://github.com/mpi4py/mpi4py/issues/418  but the workaround suggested
> +    # there (setting MPI4PY_RC_RECV_MPROBE=0) doesn't work.

I don't understand @qbisi what you wrote in the PR thread. This statement is incorrect? Have you tried yourself setting `MPI4PY_RC_RECV_MPROBE=0` it? With `mpich` of course.
