From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mount-zip: fix cross compilation, set strictDeps
Date: Sat, 27 Apr 2024 16:04:45 +0000
Message-ID: <307251.patch.17f6bdc8c324@nixpkgs.nixlore.dev>
In-Reply-To: <307251@nixpkgs.nixlore.dev>
References: <307251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307251/commits/17f6bdc8c324111a07c485b48154b8f3c59353d1
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/mount-zip/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/filesystems/mount-zip/default.nix b/pkgs/tools/filesystems/mount-zip/default.nix
index 174cdf272c8b..2610a32e7e66 100644
--- a/pkgs/tools/filesystems/mount-zip/default.nix
+++ b/pkgs/tools/filesystems/mount-zip/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   fuse,
   boost,
-  gcc,
   icu,
   libzip,
   pandoc,
@@ -22,15 +21,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-S2snseC9JAjYRberL2/CyRQTcZQ8GtGQNU3WuTqSRl4=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
-    boost
-    gcc
-    icu
     pandoc
     pkg-config
   ];
+
   buildInputs = [
+    boost
     fuse
+    icu
     libzip
   ];
 
