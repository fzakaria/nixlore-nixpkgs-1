From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Tue, 18 Mar 2025 12:10:56 +0000
Message-ID: <389678.rc2000907704@nixpkgs.nixlore.dev>
In-Reply-To: <389678.rc2000891321@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.rc2000891321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r2000907704
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slepc/package.nix b/pkgs/by-name/sl/slepc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    ]
> +    ++ lib.optionals withArpack [
> +      arpack-mpi
> +    ];
> +
> +  propagatedBuildInputs = [
> +    petsc
> +  ];

> This is kind of surprising. I thought due to the above `SLEPC_DIR` comments that `slepc` is a dependency of `petsc`, or that neither is a dependency of the other.

This propagate requirement of petsc can be vailid in the output slepc.pc file, it also ensure petsc4py the dependecy of slepc4py when enablePython=true.
