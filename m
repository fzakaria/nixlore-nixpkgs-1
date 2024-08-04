From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libcutl: 1.10.0 -> 1.11.0
Date: Sun, 04 Aug 2024 14:39:03 +0000
Message-ID: <332257.patch.7021d076502c@nixpkgs.nixlore.dev>
In-Reply-To: <332257@nixpkgs.nixlore.dev>
References: <332257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332257/commits/7021d076502c5dd4402e3343d6a05dea64873c4c
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcutl/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libcutl/package.nix b/pkgs/by-name/li/libcutl/package.nix
index 9e3edb91e714..9835b560eef2 100644
--- a/pkgs/by-name/li/libcutl/package.nix
+++ b/pkgs/by-name/li/libcutl/package.nix
@@ -1,5 +1,6 @@
 {
-  fetchurl,
+  build2,
+  fetchgit,
   gccStdenv,
   lib,
   xercesc,
@@ -7,18 +8,21 @@
 
 gccStdenv.mkDerivation (finalAttrs: {
   pname = "libcutl";
-  version = "1.10.0";
+  version = "1.11.0";
 
-  src = fetchurl {
-    url = "https://codesynthesis.com/download/libcutl/${lib.versions.majorMinor finalAttrs.version}/libcutl-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-ElFjxnDjcrR9VibVQ3n/j7re1szV23esC/WRKkAXEhw=";
+  src = fetchgit {
+    url = "https://git.codesynthesis.com/libcutl/libcutl.git";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-LY2ZyxduI6xftVjVqjNkhYPFTL5bvHC289Qcei1Kiw4=";
   };
 
+  nativeBuildInputs = [ build2 ];
+
   buildInputs = [ xercesc ];
 
   enableParallelBuilding = true;
 
-  env.NIX_CFLAGS_COMPILE = toString [ "-std=c++14" ];
+  doCheck = true;
 
   meta = {
     description = "C++ utility library from Code Synthesis";
@@ -28,7 +32,7 @@ gccStdenv.mkDerivation (finalAttrs: {
       meta-programming tests, smart pointers, containers, compiler building blocks, etc.
     '';
     homepage = "https://codesynthesis.com/projects/libcutl/";
-    changelog = "https://git.codesynthesis.com/cgit/libcutl/libcutl/plain/NEWS?h=${finalAttrs.version}";
+    changelog = "https://git.codesynthesis.com/cgit/libcutl/libcutl/log/";
     platforms = lib.platforms.all;
     maintainers = [ ];
     license = lib.licenses.mit;
