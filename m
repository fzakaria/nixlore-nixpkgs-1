From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/54] graphite2: fix build with CMake 4
Date: Sat, 29 Mar 2025 22:09:37 +0000
Message-ID: <394444.patch.82de3ea0a00e@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/82de3ea0a00e13e3b01cc3cfa19c8aec7a9237e2
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/silgraphite/graphite2.nix          | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/libraries/silgraphite/graphite2.nix b/pkgs/development/libraries/silgraphite/graphite2.nix
index 8e56d3b70dd4..5a25cb3571d7 100644
--- a/pkgs/development/libraries/silgraphite/graphite2.nix
+++ b/pkgs/development/libraries/silgraphite/graphite2.nix
@@ -53,6 +53,22 @@ stdenv.mkDerivation (finalAttrs: {
     # headers are located in the dev output:
     substituteInPlace CMakeLists.txt \
       --replace-fail ' ''${CMAKE_INSTALL_PREFIX}/include' " ${placeholder "dev"}/include"
+
+    # Fix the build with CMake 4.
+    #
+    # See: <https://github.com/silnrsi/graphite/issues/98>
+    badCmakeFiles=(
+      CMakeLists.txt
+      src/CMakeLists.txt
+      tests/{bittwiddling,json,sparsetest,utftest}/CMakeLists.txt
+      gr2fonttest/CMakeLists.txt
+    )
+    for file in "''${badCmakeFiles[@]}"; do
+      substituteInPlace "$file" \
+        --replace-fail \
+          'CMAKE_MINIMUM_REQUIRED(VERSION 2.8.0 FATAL_ERROR)' \
+          'CMAKE_MINIMUM_REQUIRED(VERSION 3.10 FATAL_ERROR)'
+    done
   '';
 
   cmakeFlags = lib.optionals static [
