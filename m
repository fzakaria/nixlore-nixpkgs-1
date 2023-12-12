From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlib: Inherit stdenv and build flags from main derivation, fix tests
Date: Tue, 12 Dec 2023 02:53:53 +0000
Message-ID: <273665.rc1423345518@nixpkgs.nixlore.dev>
In-Reply-To: <273665@nixpkgs.nixlore.dev>
References: <273665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273665#discussion_r1423345518
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix
> @@ -33,20 +35,37 @@ stdenv.mkDerivation rec {
> [...]
> +  ]
> +  ++ lib.optional guiSupport libX11
> +  ++ lib.optionals config.cudaSupport (with cudaPackages; [
> +    cuda_cudart
> +    cuda_nvcc.dev # crt/host_config.h
> +    libcublas
> +    libcurand
> +    libcusolver

If you'd like to have the smaller runtime closures right now you might want to consider using explicit outputs: `.lib`, `.dev`, `.static`.

This is because of https://github.com/NixOS/nixpkgs/issues/271792. EDIT: this won't be required in future, I hope
