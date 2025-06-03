From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Tue, 03 Jun 2025 15:04:35 +0000
Message-ID: <413255.rc2124161531@nixpkgs.nixlore.dev>
In-Reply-To: <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2124161531
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -11,19 +11,96 @@
> [...]
> +  toolchain32 = writeText "toolchain_nix_x86_32.txt" "
> +    set(CMAKE_EXE_LINKER_FLAGS_INIT \"-fuse-ld=lld\")
> +    set(CMAKE_MODULE_LINKER_FLAGS_INIT \"-fuse-ld=lld\")
> +    set(CMAKE_SHARED_LINKER_FLAGS_INIT \"-fuse-ld=lld\")
> +    set(CMAKE_SYSTEM_PROCESSOR i686)
> +    set(CMAKE_C_COMPILER clang)
> +    set(CMAKE_CXX_COMPILER clang++)
> +    set(CLANG_FLAGS \"-nodefaultlibs -nostartfiles -lstdc++ -target i686-linux-gnu -msse2 -mfpmath=sse --sysroot=${devRootFS} -iwithsysroot/usr/include\")

`lstdc++` doesn't seem to be needed anymore (actually it just triggers warning spam during build now).
