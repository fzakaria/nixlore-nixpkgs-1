From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Fri, 22 Mar 2024 14:36:36 +0000
Message-ID: <296284.rc1535693902@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1531288714@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1531288714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1535693902
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch
> @@ -0,0 +1,22 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

so it looks like that whole patch is to just avoid doing `mv $out/lib $out/lib` in post install
```diff
diff --git a/pkgs/development/compilers/llvm/18/clang/default.nix b/pkgs/development/compilers/llvm/18/clang/default.nix
index 01b33c540..8da3d0e31 100644
--- a/pkgs/development/compilers/llvm/18/clang/default.nix
+++ b/pkgs/development/compilers/llvm/18/clang/default.nix
@@ -50,8 +50,6 @@ let
 
     patches = [
       ./purity.patch
-      # https://reviews.llvm.org/D51899
-      ./gnu-install-dirs.patch
       ../../common/clang/add-nostdlibinc-flag.patch
       (substituteAll {
         src = ../../common/clang/clang-at-least-16-LLVMgold-path.patch;
@@ -70,8 +68,7 @@ let
     postInstall = ''
       ln -sv $out/bin/clang $out/bin/cpp
 
-      mkdir -p $lib/lib/clang
-      mv $lib/lib/${lib.versions.major version} $lib/lib/clang/${lib.versions.major version}
+      mv $out/lib $lib/lib
 
       # Move libclang to 'lib' output
       moveToOutput "lib/libclang.*" "$lib"
```
