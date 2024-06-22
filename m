From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16.libunwind: fix aarch64-android build
Date: Sat, 22 Jun 2024 21:57:44 +0000
Message-ID: <321586.rc1649800546@nixpkgs.nixlore.dev>
In-Reply-To: <321586.rc1649793664@nixpkgs.nixlore.dev>
References: <321586@nixpkgs.nixlore.dev> <321586.rc1649793664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321586#discussion_r1649800546
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -67,6 +67,8 @@ stdenv.mkDerivation (rec {
>      ninja python3
>    ];
>  
> +  LDFLAGS = "-unwindlib=none";
> +

Yeah, I think a comment explaining this would be great. I've been trying to use nixpkgs-review but on every system I try it crashes heh.
