From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gz-cmake: conditionally enable tests
Date: Sun, 04 May 2025 22:34:57 +0000
Message-ID: <404235.patch.8f60526ee7f6@nixpkgs.nixlore.dev>
In-Reply-To: <404235@nixpkgs.nixlore.dev>
References: <404235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404235/commits/8f60526ee7f68ae40f01082c9a07be5ad5a4d81e
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-cmake/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
index 4d5622c4c3b6..6ab3dcebd263 100644
--- a/pkgs/by-name/gz/gz-cmake/package.nix
+++ b/pkgs/by-name/gz/gz-cmake/package.nix
@@ -6,6 +6,7 @@
   doxygen,
   graphviz,
   pkg-config,
+  python3,
   nix-update-script,
 }:
 let
@@ -30,6 +31,21 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILDSYSTEM_TESTING" finalAttrs.doCheck)
+  ];
+
+  nativeCheckInputs = [ python3 ];
+
+  # 98% tests passed, 1 tests failed out of 44
+  # 44 - c_child_requires_c_nodep (Failed)
+  #
+  # Package gz-c_child_private was not found in the pkg-config search path.
+  # Perhaps you should add the directory containing `gz-c_child_private.pc'
+  # to the PKG_CONFIG_PATH environment variable
+  # No package 'gz-c_child_private' found
+  doCheck = false;
+
   # Extract the version by matching the tag's prefix.
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];
