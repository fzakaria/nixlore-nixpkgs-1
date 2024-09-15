From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build error with llvm
Date: Sun, 15 Sep 2024 03:51:03 +0000
Message-ID: <330048.rc1759958388@nixpkgs.nixlore.dev>
In-Reply-To: <330048.rc1703098477@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev> <330048.rc1703098477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048#discussion_r1759958388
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

Ditched the ARM fix for the changes introduced in the PR linked in my previous comment.
