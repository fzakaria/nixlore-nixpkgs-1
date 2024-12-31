From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_pango:_1.54.0_=E2=86=92_1.55.5?=
Date: Tue, 31 Dec 2024 19:30:09 +0000
Message-ID: <369753.patch.b4737eb58057@nixpkgs.nixlore.dev>
In-Reply-To: <369753@nixpkgs.nixlore.dev>
References: <369753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369753/commits/b4737eb58057979ce68546530d0d916e5995ec77
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pango/-/compare/1.54.0...1.55.5
---
 pkgs/development/libraries/pango/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 0e1c425cbad4..e9ac9cc0d7e8 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -29,7 +29,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pango";
-  version = "1.54.0";
+  version = "1.55.5";
 
   outputs = [
     "bin"
@@ -38,10 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optional withIntrospection "devdoc";
 
   src = fetchurl {
-    url =
-      with finalAttrs;
-      "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-ip7tdQIe5zTX/A/fOmXDu6Ud/v5K5RqbQUpgxwstHtg=";
+    url = "mirror://gnome/sources/pango/${lib.versions.majorMinor finalAttrs.version}/pango-${finalAttrs.version}.tar.xz";
+    hash = "sha256-45YSbqCCA8vY7xJjjmIi4uH9iqnKxnQwcv7cXy2CDdg=";
   };
 
   depsBuildBuild = [
@@ -115,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = finalAttrs.pname;
+      packageName = "pango";
       # 1.90 is alpha for API 2.
       freeze = "1.90.0";
     };
