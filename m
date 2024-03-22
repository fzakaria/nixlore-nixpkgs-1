From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Fri, 22 Mar 2024 18:46:08 +0000
Message-ID: <296284.rc1536041744@nixpkgs.nixlore.dev>
In-Reply-To: <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1536041744
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/clang/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/clang/gnu-install-dirs.patch
> @@ -0,0 +1,98 @@
> [...]
> +index f2b0c5cddcbb..52f37fc368ce 100644
> +--- a/lib/Headers/CMakeLists.txt
> ++++ b/lib/Headers/CMakeLists.txt
> +@@ -473,6 +473,7 @@ add_header_target("windows-resource-headers" ${windows_only_files})
> + add_header_target("utility-resource-headers" ${utility_files})
> + 
> + get_clang_resource_dir(header_install_dir SUBDIR include)
> ++set(header_install_dir ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}/${CLANG_VERSION_MAJOR}/include)

```suggestion
+set(header_install_dir ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}/clang/${CLANG_VERSION_MAJOR}/include)
```
