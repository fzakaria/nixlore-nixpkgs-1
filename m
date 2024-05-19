From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] trealla: add version tester
Date: Sun, 19 May 2024 21:04:45 +0000
Message-ID: <312990.patch.d1af472dc044@nixpkgs.nixlore.dev>
In-Reply-To: <312990@nixpkgs.nixlore.dev>
References: <312990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312990/commits/d1af472dc04421d4c3af2ea71edc15cf8afbca9f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trealla/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/tr/trealla/package.nix b/pkgs/by-name/tr/trealla/package.nix
index 7eb6837a999b..d99d5d2d51c0 100644
--- a/pkgs/by-name/tr/trealla/package.nix
+++ b/pkgs/by-name/tr/trealla/package.nix
@@ -5,6 +5,7 @@
   openssl,
   readline,
   stdenv,
+  testers,
   valgrind,
   xxd,
   # Boolean flags
@@ -68,6 +69,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkFlags = [ "test" ] ++ lib.optionals checkLeaks [ "leaks" ];
 
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        version = "v${finalAttrs.version}";
+      };
+    };
+  };
+
   meta = {
     homepage = "https://trealla-prolog.github.io/trealla/";
     description = "A compact, efficient Prolog interpreter written in ANSI C";
