From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.accelerate: fix/skip failing darwin tests
Date: Sat, 11 May 2024 16:56:28 +0000
Message-ID: <310829.rc1597477593@nixpkgs.nixlore.dev>
In-Reply-To: <310829.rc1597453668@nixpkgs.nixlore.dev>
References: <310829@nixpkgs.nixlore.dev> <310829.rc1597453668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310829#discussion_r1597477593
X-GitHub-Login: GaetanLepage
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

Indeed it works ! Running `nixpkgs-review` right now.
