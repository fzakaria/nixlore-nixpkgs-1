From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highs: 1.9.0 -> 1.10.0
Date: Thu, 20 Mar 2025 20:58:37 +0000
Message-ID: <391661.patch.0605dc61aff5@nixpkgs.nixlore.dev>
In-Reply-To: <391661@nixpkgs.nixlore.dev>
References: <391661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391661/commits/0605dc61aff51cb356640d333871bacaff458b90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highs/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/highs/package.nix b/pkgs/by-name/hi/highs/package.nix
index 8732fb834d00..60bdf77d2e81 100644
--- a/pkgs/by-name/hi/highs/package.nix
+++ b/pkgs/by-name/hi/highs/package.nix
@@ -8,15 +8,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highs";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "ERGO-Code";
     repo = "HiGHS";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-VUbYg1NRoRk0IzO6y+NaWnfjOuIYoM8pfPPqJcG7Bbo=";
+    hash = "sha256-CzHE2d0CtScexdIw95zHKY1Ao8xFodtfSNNkM6dNCac=";
   };
 
+  # CMake Error in CMakeLists.txt:
+  #   Imported target "highs::highs" includes non-existent path
+  #     "/include"
+  #   in its INTERFACE_INCLUDE_DIRECTORIES.
+  postPatch = ''
+    sed -i "/CMAKE_CUDA_PATH/d" src/CMakeLists.txt
+  '';
+
   strictDeps = true;
 
   outputs = [ "out" ];
