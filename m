From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 13:54:45 +0000
Message-ID: <367695.rc1981454445@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981454445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rccl/default.nix b/pkgs/development/rocm-modules/6/rccl/default.nix
> @@ -40,54 +62,76 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  postInstall = lib.optionalString buildTests ''
> -    mkdir -p $test/bin
> -    mv $out/bin/* $test/bin
> -    rmdir $out/bin
> -  '';
> +  postInstall =
> +    lib.optionalString useAsan ''
> +      patchelf --add-needed ${clr}/llvm/lib/linux/libclang_rt.asan-x86_64.so $out/lib/librccl.so

This should probably be dependend on an x86_64 condition somehow
