From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jedit: 5.6.0-unstable-2023-11-19 -> 5.7.0
Date: Sun, 04 Aug 2024 09:22:34 +0000
Message-ID: <332195.patch.cb2831b4077a@nixpkgs.nixlore.dev>
In-Reply-To: <332195@nixpkgs.nixlore.dev>
References: <332195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332195/commits/cb2831b4077ad6fea0808e7e75aed9a5fcbeaa40
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jedit/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/je/jedit/package.nix b/pkgs/by-name/je/jedit/package.nix
index a2ea101d61c3..43949e0df605 100644
--- a/pkgs/by-name/je/jedit/package.nix
+++ b/pkgs/by-name/je/jedit/package.nix
@@ -12,13 +12,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jedit";
-  version = "5.6.0-unstable-2023-11-19";
+  version = "5.7.0";
 
-  src = fetchsvn {
-    url = "https://svn.code.sf.net/p/jedit/svn/jEdit/trunk";
-    rev = "25703";
-    hash = "sha256-z1KTZqKl6Dlqayw/3h/JvHQK3kSfio02R8V6aCb4g4Q=";
-  };
+  src =
+    let
+      versionWithDashes = lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version;
+    in
+    fetchsvn {
+      url = "https://svn.code.sf.net/p/jedit/svn/jEdit/tags/jedit-${versionWithDashes}";
+      hash = "sha256-XfYK2C0QZrg4b//1eQcUNViRthBbXV+cbcYetzw2RG8=";
+    };
 
   ivyDeps = stdenv.mkDerivation {
     name = "${finalAttrs.pname}-${finalAttrs.version}-ivy-deps";
@@ -58,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-J5i5IhXlXw84y/4K6Vt84au4eVXVLupmtfscO+y1Fi0=";
+    outputHash = "sha256-NGSBGB7q0HpOpajJV68K0rqCOqFYNrZHsnUHW+1GSLs=";
   };
 
   # ignore a test failing because of the build environment
@@ -104,8 +107,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    changelog = "${finalAttrs.src.url}/doc/CHANGES.txt";
     description = "Programmer's text editor written in Java";
-    homepage = "http://www.jedit.org";
+    homepage = "https://www.jedit.org";
     license = lib.licenses.gpl2Only;
     mainProgram = "jedit";
     maintainers = with lib.maintainers; [ tomasajt ];
