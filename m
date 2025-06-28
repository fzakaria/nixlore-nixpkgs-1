From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] googleearth-pro: fix build
Date: Sat, 28 Jun 2025 18:02:30 +0000
Message-ID: <420805.patch.4f4cd59c743b@nixpkgs.nixlore.dev>
In-Reply-To: <420805@nixpkgs.nixlore.dev>
References: <420805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420805/commits/4f4cd59c743be37c467b7eaa257b91d24f16b014
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/googleearth-pro/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index 2b835255412d..078fb5c79689 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -37,6 +37,14 @@ let
       "amd64"
     else
       throw "Unsupported system ${stdenv.hostPlatform.system} ";
+
+  libxml2' = libxml2.overrideAttrs rec {
+    version = "2.13.8";
+    src = fetchurl {
+      url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
+      hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
+    };
+  };
 in
 mkDerivation rec {
   pname = "googleearth-pro";
@@ -70,7 +78,7 @@ mkDerivation rec {
     libXrender
     libproxy
     libxcb
-    libxml2
+    libxml2'
     sqlite
     zlib
     alsa-lib
@@ -81,9 +89,13 @@ mkDerivation rec {
   dontBuild = true;
 
   unpackPhase = ''
+    runHook preUnpack
+
     # deb file contains a setuid binary, so 'dpkg -x' doesn't work here
     mkdir deb
     dpkg --fsys-tarfile $src | tar --extract -C deb
+
+    runHook postUnpack
   '';
 
   installPhase = ''
