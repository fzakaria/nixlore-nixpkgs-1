From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Sun, 16 Mar 2025 07:09:33 +0000
Message-ID: <389678.rc1997505954@nixpkgs.nixlore.dev>
In-Reply-To: <389678.patch.1cde35aa8fd6@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.patch.1cde35aa8fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r1997505954
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -174,10 +174,18 @@ stdenv.mkDerivation rec {
> [...]
> +    [
> +      mpiCheckPhaseHook
> +    ]
> +    ++ lib.optionals pythonSupport [
> +      python3Packages.pythonImportsCheckHook
> +    ];
> +
> +  pythonImportsCheck = [ "petsc4py" ];

Nit: Technically, these could be separated to a different commit, as they are not part of the argument rename.
