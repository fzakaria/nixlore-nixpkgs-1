From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 15 Mar 2025 21:53:10 +0000
Message-ID: <367695.rc1997342941@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc1981449646@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc1981449646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1997342941
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -1,142 +1,527 @@
> [...]
> -  };
> -  libunwind = callPackage ./stage-2/libunwind.nix {
> -    inherit rocmUpdateScript;
> -    stdenv = rStdenv;
> +  inherit (llvmPackagesRocm) libunwind;
> +  inherit (llvmPackagesRocm) libcxx;
> +  # Pass through original attrs for debugging where non-overridden llvm/clang is getting used
> +  # llvm-orig = llvmPackagesRocm.llvm; # nix why-depends --derivation .#rocmPackages.clr .#rocmPackages.llvm.llvm-orig

They will fail to build if left active, only usecase is for why-depends to work out exactly what's trying to use them.

I expect they'll be needed in future until https://github.com/NixOS/nixpkgs/issues/375431 gets fixed and the risk of these sneaking in goes away.
