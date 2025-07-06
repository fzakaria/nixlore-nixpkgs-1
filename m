From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: skip spawn related tests
Date: Sun, 06 Jul 2025 08:41:34 +0000
Message-ID: <422871.rc2188113950@nixpkgs.nixlore.dev>
In-Reply-To: <422871.rc2188092666@nixpkgs.nixlore.dev>
References: <422871@nixpkgs.nixlore.dev> <422871.rc2188092666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422871#discussion_r2188113950
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -40,20 +41,27 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "mpi4py" ];
>  
>    nativeCheckInputs = [
> -    pytestCheckHook

There exists a pytest plugin [mpi-pytest](https://github.com/firedrakeproject/mpi-pytest) that is capable of running parallel mpi4py tests in fork mode without `mpiexec -n $nproc`, however this plugin is not widely used and still experiment.
