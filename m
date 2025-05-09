From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinysparql: add withSystemd option
Date: Fri, 09 May 2025 13:25:47 +0000
Message-ID: <405575.patch.ecdda978d401@nixpkgs.nixlore.dev>
In-Reply-To: <405575@nixpkgs.nixlore.dev>
References: <405575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405575/commits/ecdda978d401d9657c0f7766e63f1b1a7c78b256
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinysparql/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
index e6e7e08c54b8..6dd3302be5e2 100644
--- a/pkgs/by-name/ti/tinysparql/package.nix
+++ b/pkgs/by-name/ti/tinysparql/package.nix
@@ -29,6 +29,7 @@
   json-glib,
   avahi,
   systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   dbus,
   man-db,
   writeText,
@@ -92,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
       libstemmer
       dbus
     ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
+    ++ lib.optionals withSystemd [
       systemd
     ];
 
@@ -119,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
         "--cross-file=${crossFile}"
       ]
     )
-    ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
+    ++ lib.optionals (!withSystemd) [
       "-Dsystemd_user_services=false"
     ];
 
@@ -182,6 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    features = { inherit withSystemd; };
     updateScript = gnome.updateScript { packageName = finalAttrs.pname; };
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
