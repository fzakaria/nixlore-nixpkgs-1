From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: add libedit
Date: Sat, 31 Oct 2026 16:50:34 +0000
Message-ID: <300157.r5723855989@nixpkgs.nixlore.dev>
In-Reply-To: <300157@nixpkgs.nixlore.dev>
References: <300157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300157#pullrequestreview-5723855989
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This patch breaks our bootstrap builds, you should include the new library.

```
$ nix log /nix/store/14w8hk8cg48z3f9i37lj0visbvbnw6hg-stdenv-bootstrap-tools.drv
install_name_tool: warning: changes being made to the file will invalidate the code signature in: /nix/store/nci9hi0iplmpl12slg5azlc8f0kqvvx4-stdenv-bootstrap-tools/bin/jq
install_name_tool: warning: changes being made to the file will invalidate the code signature in: /nix/store/nci9hi0iplmpl12slg5azlc8f0kqvvx4-stdenv-bootstrap-tools/bin/jq
error: /nix/store/nci9hi0iplmpl12slg5azlc8f0kqvvx4-stdenv-bootstrap-tools/lib/libLLVM.dylib missing lib for @rpath/libedit.0.dylib
```

```diff
diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index 5d49a50c4985..4a0fd828b746 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -20,6 +20,7 @@
   gzip,
   jq,
   ld64,
+  libedit,
   libffi,
   libiconv,
   libplist,
@@ -168,6 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
       cp -d ${getLib llvmPackages.compiler-rt}/lib/darwin/libclang_rt.{,profile_}osx.a  $out/lib/darwin
       cp -d ${getLib llvmPackages.compiler-rt}/lib/libclang_rt.{,profile_}osx.a $out/lib
       cp -d ${getLib llvmPackages.llvm}/lib/libLLVM.dylib $out/lib
+      cp -d ${getLib libedit}/lib/libedit*.dylib $out/lib
       cp -d ${getLib libffi}/lib/libffi*.dylib $out/lib
 
       cp -rd ${getDev llvmPackages.libcxx}/include/c++ $out/include
```
