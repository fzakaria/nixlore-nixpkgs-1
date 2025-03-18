From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Tue, 18 Mar 2025 12:17:29 +0000
Message-ID: <389678.rc2000917855@nixpkgs.nixlore.dev>
In-Reply-To: <389678.rc2000891321@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.rc2000891321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r2000917855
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

Slepc depend on petsc, petsc can be configured to download and install slepc as additional software after petsc is installed. Likewise, mfem, hpddm also  depend on petsc, and you can install them together with petsc by specifying --download-mfem=1 --download-hpddm=1
