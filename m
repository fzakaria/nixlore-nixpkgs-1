From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/54] cjson: fix build with CMake 4
Date: Sat, 29 Mar 2025 22:09:41 +0000
Message-ID: <394444.patch.46dd6d3b7263@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/46dd6d3b7263def00e084fa48ac1bbfb47a4a0da
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cj/cjson/package.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cj/cjson/package.nix b/pkgs/by-name/cj/cjson/package.nix
index b04408ec499b..c1fa9f4c55cd 100644
--- a/pkgs/by-name/cj/cjson/package.nix
+++ b/pkgs/by-name/cj/cjson/package.nix
@@ -22,11 +22,24 @@ stdenv.mkDerivation rec {
     lib.cmakeBool "ENABLE_CUSTOM_COMPILER_FLAGS" false
   );
 
-  # cJSON actually uses C99 standard, not C89
-  # https://github.com/DaveGamble/cJSON/issues/275
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace -std=c89 -std=c99
-  '';
+  postPatch =
+    # cJSON actually uses C99 standard, not C89
+    # https://github.com/DaveGamble/cJSON/issues/275
+    ''
+      substituteInPlace CMakeLists.txt --replace -std=c89 -std=c99
+    ''
+    # Fix the build with CMake 4.
+    #
+    # See:
+    # * <https://github.com/DaveGamble/cJSON/issues/946>
+    # * <https://github.com/DaveGamble/cJSON/pull/935>
+    # * <https://github.com/DaveGamble/cJSON/pull/949>
+    + ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          'cmake_minimum_required(VERSION 3.0)' \
+          'cmake_minimum_required(VERSION 3.10)'
+    '';
 
   meta = with lib; {
     homepage = "https://github.com/DaveGamble/cJSON";
