From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Change llvm packages for gcc offload
Date: Fri, 20 Dec 2024 19:11:31 +0000
Message-ID: <366903.patch.0872290b7f73@nixpkgs.nixlore.dev>
In-Reply-To: <366903@nixpkgs.nixlore.dev>
References: <366903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366903/commits/0872290b7f7356a971eaea3ceb2e83ffe107125d
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/dependencies.nix     | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/dependencies.nix b/pkgs/development/compilers/gcc/common/dependencies.nix
index f679ca35064c..89ccdb66e4f5 100644
--- a/pkgs/development/compilers/gcc/common/dependencies.nix
+++ b/pkgs/development/compilers/gcc/common/dependencies.nix
@@ -34,14 +34,17 @@ let
 
   ## llvm18 fails with gcc <14
   # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114419
-  llvmAmd = buildPackages.runCommand "${buildPackages.llvm.name}-wrapper" {} ''
-    mkdir -p $out/bin
-    for a in ar nm ranlib; do
-      ln -s ${buildPackages.llvmPackages.llvm}/bin/llvm-$a $out/bin/amdgcn-amdhsa-$a
-    done
-    ln -s ${buildPackages.llvmPackages.llvm}/bin/llvm-mc $out/bin/amdgcn-amdhsa-as
-    ln -s ${buildPackages.llvmPackages.lld}/bin/lld $out/bin/amdgcn-amdhsa-ld
-  '';
+  llvmAmd =
+    let
+      llvm = buildPackages.llvmPackages_19;
+    in buildPackages.runCommand "${llvm.llvm.name}-wrapper" {} ''
+      mkdir -p $out/bin
+      for a in ar nm ranlib; do
+        ln -s ${llvm.llvm}/bin/llvm-$a $out/bin/amdgcn-amdhsa-$a
+      done
+      ln -s ${llvm.llvm}/bin/llvm-mc $out/bin/amdgcn-amdhsa-as
+      ln -s ${llvm.lld}/bin/lld $out/bin/amdgcn-amdhsa-ld
+    '';
 in
 
 {
