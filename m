From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Package.mpi4py: align with upstream checkPhase
Date: Sun, 13 Apr 2025 18:33:20 +0000
Message-ID: <398388.rc2041182872@nixpkgs.nixlore.dev>
In-Reply-To: <398388.patch.61831e67cb21@nixpkgs.nixlore.dev>
References: <398388@nixpkgs.nixlore.dev> <398388.patch.61831e67cb21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398388#discussion_r2041182872
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -34,9 +34,10 @@ buildPythonPackage rec {
>      mpi
>    ];
>  
> -  pythonImportsCheck = [ "mpi4py" ];
> +  # Some tests are known to fail when using MPICH

Could you add a little bit more information about this please? Are there any failures that are known by upstream and you can link to? Do they wish to support other MPI implementations? If not, and they simply state that in their docs that only openmpi is supported / tested, then a link to this statement would be nice, along with a small quote of the failures you encountered.
