From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rauc: 1.13 -> 1.14, enable composefs
Date: Wed, 09 Apr 2025 18:18:35 +0000
Message-ID: <397432.patch.ee2eef2b3afc@nixpkgs.nixlore.dev>
In-Reply-To: <397432@nixpkgs.nixlore.dev>
References: <397432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397432/commits/ee2eef2b3afc187ef256df813cc8c5da584d6dcc
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes: https://pengutronix.de/de/blog/2025-04-09-rauc-v1-14-released.html
---
 pkgs/by-name/ra/rauc/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rauc/package.nix b/pkgs/by-name/ra/rauc/package.nix
index 26448f01cef5..4ee055688382 100644
--- a/pkgs/by-name/ra/rauc/package.nix
+++ b/pkgs/by-name/ra/rauc/package.nix
@@ -1,4 +1,5 @@
 {
+  composefs,
   curl,
   dbus,
   fetchFromGitHub,
@@ -18,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rauc";
-  version = "1.13";
+  version = "1.14";
 
   src = fetchFromGitHub {
     owner = "rauc";
     repo = "rauc";
     rev = "v${version}";
-    sha256 = "sha256-Vq1dudB8OQveclAIVgiB8jbtp4o2Ga5v61Y6JUjOpbs=";
+    sha256 = "sha256-tpynDSCQ8E5DE82BvIJ2lEmwFQQpyYkV9UqjKKlArpw=";
   };
 
   passthru = {
@@ -41,6 +42,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    composefs
     curl
     dbus
     glib
@@ -53,6 +55,7 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "--buildtype=release"
+    (lib.mesonEnable "composefs" true)
     (lib.mesonOption "systemdunitdir" "${placeholder "out"}/lib/systemd/system")
     (lib.mesonOption "dbusinterfacesdir" "${placeholder "out"}/share/dbus-1/interfaces")
     (lib.mesonOption "dbuspolicydir" "${placeholder "out"}/share/dbus-1/system.d")
