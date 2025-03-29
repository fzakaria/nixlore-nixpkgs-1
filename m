From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/54] cpptoml: fix build with CMake 4
Date: Sat, 29 Mar 2025 22:09:43 +0000
Message-ID: <394444.patch.7001e44a3bb3@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/7001e44a3bb3b11b3f0e9f23b6287f6a6c4afd02
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpptoml/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/cp/cpptoml/package.nix b/pkgs/by-name/cp/cpptoml/package.nix
index 9cc05daed374..825a8b61b67f 100644
--- a/pkgs/by-name/cp/cpptoml/package.nix
+++ b/pkgs/by-name/cp/cpptoml/package.nix
@@ -34,6 +34,19 @@ stdenv.mkDerivation {
     "-DCPPTOML_BUILD_EXAMPLES=OFF"
   ];
 
+  # Fix the build with CMake 4.
+  #
+  # See:
+  #
+  # * <https://github.com/skystrife/cpptoml/pull/132>
+  # * <https://github.com/facebook/watchman/issues/1286>
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'cmake_minimum_required(VERSION 3.1.0)' \
+        'cmake_minimum_required(VERSION 3.10)'
+  '';
+
   meta = with lib; {
     description = "C++ TOML configuration library";
     homepage = "https://github.com/skystrife/cpptoml";
