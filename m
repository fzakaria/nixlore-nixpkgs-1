From: "Patryk Sondej" <patryk.sondej@grupawp.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages.tblgen: fix build on darwin
Date: Mon, 27 Jan 2025 07:22:45 +0000
Message-ID: <377225.patch.1d6e6197558f@nixpkgs.nixlore.dev>
In-Reply-To: <377225@nixpkgs.nixlore.dev>
References: <377225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377225/commits/1d6e6197558f6143c10785a2c61aeaf1ec751aec
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/tblgen.nix          | 40 +++++++++++--------
 1 file changed, 24 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
index 3ff4fbdb5624..c18f1bd2787e 100644
--- a/pkgs/development/compilers/llvm/common/tblgen.nix
+++ b/pkgs/development/compilers/llvm/common/tblgen.nix
@@ -79,22 +79,30 @@ let
       python3
     ];
 
-    cmakeFlags = [
-      # Projects with tablegen-like tools.
-      "-DLLVM_ENABLE_PROJECTS=${
-        lib.concatStringsSep ";" (
-          [
-            "llvm"
-            "clang"
-            "clang-tools-extra"
-            "lldb"
-          ]
-          ++ lib.optionals (lib.versionAtLeast release_version "16") [
-            "mlir"
-          ]
-        )
-      }"
-    ] ++ devExtraCmakeFlags;
+    cmakeFlags =
+      [
+        # Projects with tablegen-like tools.
+        "-DLLVM_ENABLE_PROJECTS=${
+          lib.concatStringsSep ";" (
+            [
+              "llvm"
+              "clang"
+              "clang-tools-extra"
+              "lldb"
+            ]
+            ++ lib.optionals (lib.versionAtLeast release_version "16") [
+              "mlir"
+            ]
+          )
+        }"
+      ]
+      # LLDB test suite requires libc++ on darwin, but we need compile only lldb-tblgen
+      # These flags are needed only for evaluating the CMake file.
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        "-DLLDB_INCLUDE_TESTS=OFF"
+        "-DLIBXML2_INCLUDE_DIR=/non-existent"
+      ]
+      ++ devExtraCmakeFlags;
 
     # List of tablegen targets.
     ninjaFlags =
