From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.lldb: add patch to remove origin variable
Date: Fri, 31 May 2024 03:41:16 +0000
Message-ID: <316045.rc1621654971@nixpkgs.nixlore.dev>
In-Reply-To: <316045.patch.77d03eb68cfb@nixpkgs.nixlore.dev>
References: <316045@nixpkgs.nixlore.dev> <316045.patch.77d03eb68cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316045#discussion_r1621654971
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/lldb/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/12/lldb/gnu-install-dirs.patch
> @@ -89,3 +89,16 @@ index b5633e2..86e4738 100644
> [...]
> +--- a/source/API/CMakeLists.txt	2024-05-30 19:08:14.241656491 -0700
> ++++ b/source/API/CMakeLists.txt	2024-05-30 19:08:48.218219667 -0700
> +@@ -118,7 +118,7 @@
> + # (LLVM_LINK_LLVM_DYLIB). Add an additional rpath $ORIGIN/../../../../lib so
> + # that _lldb.so can be loaded from Python.
> + if(LLDB_ENABLE_PYTHON AND (BUILD_SHARED_LIBS OR LLVM_LINK_LLVM_DYLIB) AND UNIX AND NOT APPLE)
> +-  set_property(TARGET liblldb APPEND PROPERTY INSTALL_RPATH "\$ORIGIN/../../../../lib${LLVM_LIBDIR_SUFFIX}")
> ++  set_property(TARGET liblldb APPEND PROPERTY INSTALL_RPATH "${LLVM_LIBRARY_DIR}")

```suggestion
+  # set_property(TARGET liblldb APPEND PROPERTY INSTALL_RPATH "${LLVM_LIBRARY_DIR}")
```
