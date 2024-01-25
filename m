From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: unbreak for cudaPackages_12
Date: Thu, 25 Jan 2024 02:46:28 +0000
Message-ID: <283640.rc1465777831@nixpkgs.nixlore.dev>
In-Reply-To: <283640.rc1465759586@nixpkgs.nixlore.dev>
References: <283640@nixpkgs.nixlore.dev> <283640.rc1465759586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283640#discussion_r1465777831
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -142,6 +142,8 @@ stdenv.mkDerivation {
>    ] ++ lists.optionals rocmSupport [
>      "-DCMAKE_C_COMPILER=${rocmPackages.clr}/bin/hipcc"
>      "-DCMAKE_CXX_COMPILER=${rocmPackages.clr}/bin/hipcc"
> +  ] ++ lists.optionals (cudaPackages.cudaAtLeast "12.0.0") [
> +    (lib.cmakeBool "USE_FORTRAN" false)

Didn't test how the option affects cuda11 (it's somewhat late in the night...), this way we only specify it for cuda12
