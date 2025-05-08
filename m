From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ignition: 1.1.3 -> 2.1.1
Date: Thu, 08 May 2025 22:57:50 +0000
Message-ID: <405402.patch.079320251554@nixpkgs.nixlore.dev>
In-Reply-To: <405402@nixpkgs.nixlore.dev>
References: <405402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405402/commits/07932025155462e4b0363b39d76188dffb91df6b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/ignition/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ig/ignition/package.nix b/pkgs/by-name/ig/ignition/package.nix
index 3d934752cce4..285bdfb7d6e1 100644
--- a/pkgs/by-name/ig/ignition/package.nix
+++ b/pkgs/by-name/ig/ignition/package.nix
@@ -10,6 +10,7 @@
   meson,
   ninja,
   pkg-config,
+  typescript,
   wrapGAppsHook4,
 
   gjs,
@@ -19,13 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ignition";
-  version = "1.1.3";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "flattool";
     repo = "ignition";
     tag = finalAttrs.version;
-    hash = "sha256-XVBlwonMHb78XF6mpPYLJ68E5Tb+dFVFqNSsVCCS0xc=";
+    fetchSubmodules = true;
+    hash = "sha256-T0bVMJnJPpKdS5T6rPxVAEvIXFNSj5BtypaexSJhl2I=";
   };
 
   patches = [
@@ -46,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+    typescript
     wrapGAppsHook4
   ];
 
