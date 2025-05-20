From: "Golbinex" <2061409-Golbinex@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] devede: 4.19.0 -> 4.21.0
Date: Tue, 20 May 2025 11:08:07 +0000
Message-ID: <409034.patch.453f97c7e2b7@nixpkgs.nixlore.dev>
In-Reply-To: <409034@nixpkgs.nixlore.dev>
References: <409034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409034/commits/453f97c7e2b79b90709f0e0618d9f263757b8314
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devede/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devede/package.nix b/pkgs/by-name/de/devede/package.nix
index d9342d690216..54f422ed4a7d 100644
--- a/pkgs/by-name/de/devede/package.nix
+++ b/pkgs/by-name/de/devede/package.nix
@@ -12,6 +12,7 @@
   wrapGAppsHook3,
   gdk-pixbuf,
   gobject-introspection,
+  nix-update-script,
 }:
 
 let
@@ -25,14 +26,14 @@ let
 in
 buildPythonApplication rec {
   pname = "devede";
-  version = "4.19.0";
+  version = "4.21.0";
   namePrefix = "";
 
   src = fetchFromGitLab {
     owner = "rastersoft";
     repo = "devedeng";
     rev = version;
-    hash = "sha256-hjt2bXQov4lC6O4VY/eu/PZ2taSKng9gRhFDFhQR9SY=";
+    hash = "sha256-sLJkIKw0ciX6spugbdO0eZ1dIkoHfuu5e/f2XwA70a0=";
   };
 
   nativeBuildInputs = [
@@ -66,6 +67,8 @@ buildPythonApplication rec {
       --replace "/usr/local/share" "$out/share"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "DVD Creator for Linux";
     homepage = "https://www.rastersoft.com/programas/devede.html";
