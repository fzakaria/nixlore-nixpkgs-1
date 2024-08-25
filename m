From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_19: fix building libclc, add aliases
Date: Sun, 25 Aug 2024 02:52:14 +0000
Message-ID: <336465.rc1730199631@nixpkgs.nixlore.dev>
In-Reply-To: <336465.rc1726692262@nixpkgs.nixlore.dev>
References: <336465@nixpkgs.nixlore.dev> <336465.rc1726692262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336465#discussion_r1730199631
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libclc/find-program.patch b/pkgs/development/compilers/llvm/common/libclc/find-program.patch
> @@ -0,0 +1,11 @@
> +--- a/CMakeLists.txt	2024-08-21 20:41:19.301382341 -0700
> ++++ b/CMakeLists.txt	2024-08-21 20:41:31.098001312 -0700
> +@@ -55,7 +55,7 @@
> +   # Import required tools
> +   if( NOT EXISTS ${LIBCLC_CUSTOM_LLVM_TOOLS_BINARY_DIR} )
> +     foreach( tool IN ITEMS clang llvm-as llvm-link opt )
> +-      find_program( LLVM_TOOL_${tool} ${tool} PATHS ${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH )
> ++      find_program( LLVM_TOOL_${tool} ${tool} )

Ok, I have found a fix that can be upstreamed. Going to begin the process of upstreaming.
