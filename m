From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: condition doFakeLibgcc on !stdenv.hostPlatform.isStatic
Date: Mon, 16 Jun 2025 20:54:42 +0000
Message-ID: <417354.rc2150867523@nixpkgs.nixlore.dev>
In-Reply-To: <417354.patch.8f10f4f46933@nixpkgs.nixlore.dev>
References: <417354@nixpkgs.nixlore.dev> <417354.patch.8f10f4f46933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417354#discussion_r2150867523
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -12,7 +12,7 @@
>    python3,
>    libcxx,
>    enableShared ? !stdenv.hostPlatform.isStatic,
> -  doFakeLibgcc ? stdenv.hostPlatform.useLLVM,
> +  doFakeLibgcc ? stdenv.hostPlatform.useLLVM && !stdenv.hostPlatform.isStatic,

This isn't right, we can easily fix the error by referring to the library extension in `hostPlatform`.
https://github.com/NixOS/nixpkgs/blob/f4c841ae5ea4b08546489a4d93b3ea583f3049d6/lib/systems/default.nix#L192
