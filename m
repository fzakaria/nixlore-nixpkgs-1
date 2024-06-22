From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16.libunwind: fix aarch64-android build
Date: Sat, 22 Jun 2024 21:03:03 +0000
Message-ID: <321586.rc1649793664@nixpkgs.nixlore.dev>
In-Reply-To: <321586.patch.ca473b1b2bf1@nixpkgs.nixlore.dev>
References: <321586@nixpkgs.nixlore.dev> <321586.patch.ca473b1b2bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321586#discussion_r1649793664
X-GitHub-Login: paparodeo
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

this seems out of place -- most / all options for the llvm toolchains are selected via cmake defines. why is this one different, and why is it ok for it to be unconditional. there needs to be a comment providing why this is required.
