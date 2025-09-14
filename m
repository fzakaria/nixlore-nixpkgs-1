From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: add fake libgcc
Date: Sun, 14 Sep 2025 10:31:27 +0000
Message-ID: <330037.rc2347245079@nixpkgs.nixlore.dev>
In-Reply-To: <330037.patch.4f8431266ce9@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev> <330037.patch.4f8431266ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037#discussion_r2347245079
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -12,6 +12,7 @@
>    python3,
>    libcxx,
>    enableShared ? !stdenv.hostPlatform.isStatic,
> +  doFakeLibgcc ? stdenv.hostPlatform.useLLVM,

This should also depend on `enableShared` I think? Otherwise this produces broken symlinks when building it as a static library, because there will be no `$out/lib/libunwind.so` to link to.
