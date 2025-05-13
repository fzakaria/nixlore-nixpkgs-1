From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gz-cmake: enable tests again
Date: Tue, 13 May 2025 12:54:10 +0000
Message-ID: <406744.patch.95e07f4bd3a4@nixpkgs.nixlore.dev>
In-Reply-To: <406744@nixpkgs.nixlore.dev>
References: <406744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406744/commits/95e07f4bd3a4b7f015b0bdecf9778b63649d5c18
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-cmake/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
index 6ab3dcebd263..38a825b0d4ab 100644
--- a/pkgs/by-name/gz/gz-cmake/package.nix
+++ b/pkgs/by-name/gz/gz-cmake/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+bMOcGWfcwPhxR9CBp4iH02CZC4oplCjsTDpPDsDnSs=";
   };
 
+  postPatch = ''
+    patchShebangs examples/test_c_child_requires_c_no_deps.bash
+    substituteInPlace examples/CMakeLists.txt --replace-fail \
+      "$""{CMAKE_INSTALL_LIBDIR}" "${if stdenv.isDarwin then "lib" else "lib64"}"
+  '';
+
   nativeBuildInputs = [
     cmake
     doxygen
@@ -37,14 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [ python3 ];
 
-  # 98% tests passed, 1 tests failed out of 44
-  # 44 - c_child_requires_c_nodep (Failed)
-  #
-  # Package gz-c_child_private was not found in the pkg-config search path.
-  # Perhaps you should add the directory containing `gz-c_child_private.pc'
-  # to the PKG_CONFIG_PATH environment variable
-  # No package 'gz-c_child_private' found
-  doCheck = false;
+  doCheck = true;
 
   # Extract the version by matching the tag's prefix.
   passthru.updateScript = nix-update-script {
