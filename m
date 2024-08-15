From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build error with llvm
Date: Thu, 15 Aug 2024 20:41:49 +0000
Message-ID: <330048.rc1718967476@nixpkgs.nixlore.dev>
In-Reply-To: <330048.rc1703098477@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev> <330048.rc1703098477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048#discussion_r1718967476
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -417,7 +425,9 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
>  
>    enableParallelBuilding = true;
>  
> -  hardeningDisable = [ "bindnow" "format" "fortify" "stackprotector" "pic" "pie" ];
> +  hardeningDisable = [ "bindnow" "format" "fortify" "stackprotector" "pic" "pie" ]
> +    # Clang does not support zerocallusedregs on arm

It looks like this shouldn't be coded into the cc-wrapper, `hardeningUnsupportedFlagsByTargetPlatform` already adds `zerocallusedregs` when the target platform is a 32-bit ARM system. However, the way Linux invokes stuff we cannot dynamically switch out the compiler that way. Unless we could figure out how to have cc-wrapper identify hardening options which aren't supported when changing between 64 and 32 bit.
