From: "Patryk Sondej" <patryk.sondej@grupawp.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages.tblgen: add missing lldb-tblgen
Date: Mon, 27 Jan 2025 07:22:44 +0000
Message-ID: <377225.patch.cc733c844a37@nixpkgs.nixlore.dev>
In-Reply-To: <377225@nixpkgs.nixlore.dev>
References: <377225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377225/commits/cc733c844a37caf7a813b79c839d32ed2be43178
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/tblgen.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
index 49cbcb0af2ca..3ff4fbdb5624 100644
--- a/pkgs/development/compilers/llvm/common/tblgen.nix
+++ b/pkgs/development/compilers/llvm/common/tblgen.nix
@@ -50,6 +50,7 @@ let
           cp -r ${monorepoSrc}/clang "$out"
           cp -r ${monorepoSrc}/clang-tools-extra "$out"
           cp -r ${monorepoSrc}/mlir "$out"
+          cp -r ${monorepoSrc}/lldb "$out"
         ''
       )
     else
@@ -86,6 +87,7 @@ let
             "llvm"
             "clang"
             "clang-tools-extra"
+            "lldb"
           ]
           ++ lib.optionals (lib.versionAtLeast release_version "16") [
             "mlir"
@@ -99,6 +101,7 @@ let
       [
         "clang-tblgen"
         "llvm-tblgen"
+        "lldb-tblgen"
       ]
       ++ lib.optionals (lib.versionAtLeast release_version "15") [
         "clang-tidy-confusable-chars-gen"
@@ -114,6 +117,10 @@ let
 
     installPhase = ''
       mkdir -p $out
+
+      # Remove useless files
+      rm -f bin/{lldb-dotest,lldb-repro,llvm-lit,update_core_linalg_named_ops.sh}
+
       cp -ar bin $out/bin
     '';
   });
