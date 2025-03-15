From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 15 Mar 2025 22:00:41 +0000
Message-ID: <367695.rc1997348368@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc1981454445@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc1981454445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1997348368
X-GitHub-Login: LunNova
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

`parsed.cpu.name` or `linux_arch` from stdenv platform?
