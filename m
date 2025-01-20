From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 20 Jan 2025 22:28:07 +0000
Message-ID: <367695.rc1922885724@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc1922818955@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc1922818955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1922885724
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -1,142 +1,500 @@
> [...]
> -  libcxx = callPackage ./stage-2/libcxx.nix {
> -    inherit rocmUpdateScript;
> -    stdenv = rStdenv;
> -  };
> -  compiler-rt = callPackage ./stage-2/compiler-rt.nix {
> -    inherit rocmUpdateScript llvm;
> -    stdenv = rStdenv;
> +  inherit (llvmPackagesRocm) compiler-rt compiler-rt-libc;

Seems to work! Getting much more sensible results out of phi4, gemma2 and moondream :tada: 
Thanks for finding this
