From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: add libedit
Date: Sun, 16 Jun 2024 13:08:48 +0000
Message-ID: <300157.rc1641854451@nixpkgs.nixlore.dev>
In-Reply-To: <300157.r2121427535@nixpkgs.nixlore.dev>
References: <300157@nixpkgs.nixlore.dev> <300157.r2121427535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300157#discussion_r1641854451
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/llvm/default.nix b/pkgs/development/compilers/llvm/17/llvm/default.nix
> @@ -313,6 +314,7 @@ stdenv.mkDerivation (rec {
>      "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
>      "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
>      "-DLLVM_ENABLE_DUMP=ON"
> +    "-DLLVM_ENABLE_LIBEDIT=FORCE_ON"

Is FORCE_ON necessary? If it is, can you conditionalize it on `libedit != null` so that it can be switched off with `.override { libedit = null; }`.
