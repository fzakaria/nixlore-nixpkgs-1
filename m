From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] rocmPackages: fix rocmlir build (e2e test generation)
Date: Sat, 10 Feb 2024 19:14:14 +0000
Message-ID: <287846.patch.1c842526a434@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846/commits/1c842526a434290b974809a2c7602ec88e856b3e
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/default.nix         | 2 +-
 pkgs/development/rocm-modules/6/rocmlir/default.nix | 7 ++++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index 551560cadee1..982a9296a253 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -214,7 +214,7 @@ in rec {
   };
 
   rocmlir = callPackage ./rocmlir {
-    inherit rocmUpdateScript rocm-cmake clr;
+    inherit rocmUpdateScript rocm-cmake rocminfo clr;
     stdenv = llvm.rocmClangStdenv;
   };
 
diff --git a/pkgs/development/rocm-modules/6/rocmlir/default.nix b/pkgs/development/rocm-modules/6/rocmlir/default.nix
index 78ce510e797f..d8747009a10e 100644
--- a/pkgs/development/rocm-modules/6/rocmlir/default.nix
+++ b/pkgs/development/rocm-modules/6/rocmlir/default.nix
@@ -4,6 +4,7 @@
 , rocmUpdateScript
 , cmake
 , rocm-cmake
+, rocminfo
 , ninja
 , clr
 , git
@@ -89,8 +90,12 @@ in stdenv.mkDerivation (finalAttrs: {
     patchShebangs mlir
     patchShebangs external/llvm-project/mlir/lib/Dialect/GPU/AmdDeviceLibsIncGen.py
 
+    # remove when no longer required
+    substituteInPlace mlir/test/{e2e/generateE2ETest.py,fusion/e2e/generate-fusion-tests.py} \
+      --replace-fail "\"/opt/rocm/bin" "\"${rocminfo}/bin"
+
     substituteInPlace mlir/utils/performance/common/CMakeLists.txt \
-      --replace "/opt/rocm" "${clr}"
+      --replace-fail "/opt/rocm" "${clr}"
   '';
 
   dontBuild = true;
