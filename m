From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Sun, 24 Mar 2024 16:56:51 +0000
Message-ID: <296284.rc1536862629@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1536828944@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1536828944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1536862629
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs.patch
> @@ -0,0 +1,137 @@
> [...]
> +     set(output_dir "${CMAKE_INSTALL_BINDIR}")
> +   endif()
> +@@ -2344,16 +2344,37 @@ function(llvm_setup_rpath name)
> + 
> +   if (APPLE)
> +     set(_install_name_dir INSTALL_NAME_DIR "@rpath")
> +-    set(_install_rpath "@loader_path/../lib${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
> ++    set(_install_rpath "@loader_path/../${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})

Done
