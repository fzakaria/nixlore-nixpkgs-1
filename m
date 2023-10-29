From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wyoming/faster-whisper: pass device config to executable
Date: Sun, 29 Oct 2023 22:44:07 +0000
Message-ID: <264214.rc1375527949@nixpkgs.nixlore.dev>
In-Reply-To: <264214.patch.479138acc513@nixpkgs.nixlore.dev>
References: <264214@nixpkgs.nixlore.dev> <264214.patch.479138acc513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264214#discussion_r1375527949
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ctranslate2/default.nix b/pkgs/development/libraries/ctranslate2/default.nix
> @@ -49,6 +53,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = lib.optionals withMkl [
>      mkl
> +  ] ++ lib.optionals withCUDA [
> +    cudatoolkit

Could you try if this works with `cudaPackages.*` instead? It's `cuda_nvcc` in `nativeBuildInputs` and `cuda_cudart`&c in `buildInputs`. The run-file based `cudatoolkit` is being phased out
