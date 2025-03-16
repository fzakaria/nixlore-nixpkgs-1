From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Sun, 16 Mar 2025 07:09:56 +0000
Message-ID: <389678.rc1997506039@nixpkgs.nixlore.dev>
In-Reply-To: <389678.patch.1cde35aa8fd6@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.patch.1cde35aa8fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r1997506039
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -174,10 +174,18 @@ stdenv.mkDerivation rec {
> [...]
> +      python3Packages.pythonImportsCheckHook
> +    ];
> +
> +  pythonImportsCheck = [ "petsc4py" ];
>  
>    passthru = {
> -    inherit mpiSupport;
> +    inherit mpiSupport pythonSupport;

Same nit here - could be separated to a different commit.
