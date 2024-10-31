From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jasp-desktop: add patch to fix crash when using qt 6.8
Date: Thu, 31 Oct 2024 00:33:49 +0000
Message-ID: <352505.patch.ac976c912dfb@nixpkgs.nixlore.dev>
In-Reply-To: <352505@nixpkgs.nixlore.dev>
References: <352505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352505/commits/ac976c912dfb054039f2589fa6d3b291a323001f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasp-desktop/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jasp-desktop/package.nix b/pkgs/by-name/ja/jasp-desktop/package.nix
index 08fd1425fc39..2fb25136e503 100644
--- a/pkgs/by-name/ja/jasp-desktop/package.nix
+++ b/pkgs/by-name/ja/jasp-desktop/package.nix
@@ -2,9 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   buildEnv,
   linkFarm,
-  substituteAll,
+  replaceVars,
   R,
   rPackages,
   cmake,
@@ -58,10 +59,15 @@ stdenv.mkDerivation {
 
   patches = [
     # remove unused cmake deps, ensure boost is dynamically linked, patch readstat path
-    (substituteAll {
-      src = ./cmake.patch;
+    (replaceVars ./cmake.patch {
       inherit readstat;
     })
+
+    (fetchpatch {
+      name = "fix-qt-6.8-crash.patch";
+      url = "https://github.com/jasp-stats/jasp-desktop/commit/d96a35d262312f72081ac3f96ae8c2ae7c796b0.patch";
+      hash = "sha256-KcsFy1ImPTHwDKN5Umfoa9CbtQn7B3FNu/Srr0dEJGA=";
+    })
   ];
 
   cmakeFlags = [
