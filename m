From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_19: fix building libclc, add aliases
Date: Thu, 22 Aug 2024 16:30:02 +0000
Message-ID: <336465.rc1727466415@nixpkgs.nixlore.dev>
In-Reply-To: <336465.rc1726692262@nixpkgs.nixlore.dev>
References: <336465@nixpkgs.nixlore.dev> <336465.rc1726692262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336465#discussion_r1727466415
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

We need it because LLVM 19 changes how it finds the host tools. It looks like there's a way to change it in the configure flags but that doesn't work. It tries looking inside `LLVM_TOOLS_BINARY_DIR` which isn't where the tools are at so remove the paths and ensure it uses the default path.

I added an explanation in a comment & in the commit message.
