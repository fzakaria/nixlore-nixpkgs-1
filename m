From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.accelerate: fix/skip failing darwin tests
Date: Sat, 11 May 2024 14:02:39 +0000
Message-ID: <310829.rc1597453668@nixpkgs.nixlore.dev>
In-Reply-To: <310829.patch.654f69d29f0d@nixpkgs.nixlore.dev>
References: <310829@nixpkgs.nixlore.dev> <310829.patch.654f69d29f0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310829#discussion_r1597453668
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
> @@ -89,6 +89,10 @@ buildPythonPackage rec {
>    ] ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
>      # RuntimeError: torch_shm_manager: execl failed: Permission denied
>      "CheckpointTest"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # CppCompileError: C++ compile error
> +    # OpenMP support not found.
> +    "test_convert_to_fp32"

How about adding `llvmPackages.openmp` to `buildInputs`?
