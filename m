From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: skip spawn related tests
Date: Sun, 06 Jul 2025 07:59:35 +0000
Message-ID: <422871.rc2188092225@nixpkgs.nixlore.dev>
In-Reply-To: <422871.patch.b80fccf9acd5@nixpkgs.nixlore.dev>
References: <422871@nixpkgs.nixlore.dev> <422871.patch.b80fccf9acd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422871#discussion_r2188092225
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -48,6 +48,10 @@ buildPythonPackage rec {
>  
>    doCheck = true;
>  
> +  # skip spawn related tests for openmpi implemention
> +  # see https://github.com/mpi4py/mpi4py/issues/545#issuecomment-2343011460
> +  env.MPI4PY_TEST_SPAWN = if mpi.pname == "openmpi" then 0 else 1;

Have you tried this without the switch away from `pytestCheckHook`?
