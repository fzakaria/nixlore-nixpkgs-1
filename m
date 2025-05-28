From: "snowyeline" <e12l@e12l.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt.screengrab: 2.10.0 -> 3.0.0
Date: Wed, 28 May 2025 08:17:03 +0000
Message-ID: <411675.patch.28a045733626@nixpkgs.nixlore.dev>
In-Reply-To: <411675@nixpkgs.nixlore.dev>
References: <411675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411675/commits/28a045733626e76cde6bb2b2d89bcada58750e31
X-GitHub-Login: snowyeline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/screengrab/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/screengrab/default.nix b/pkgs/desktops/lxqt/screengrab/default.nix
index 430e2abff2b5..e652e55424d8 100644
--- a/pkgs/desktops/lxqt/screengrab/default.nix
+++ b/pkgs/desktops/lxqt/screengrab/default.nix
@@ -6,30 +6,34 @@
   autoPatchelfHook,
   gitUpdater,
   kwindowsystem,
+  layer-shell-qt,
   libXdmcp,
   libpthreadstubs,
   libqtxdg,
+  lxqt-build-tools,
   perl,
   pkg-config,
   qtbase,
   qtsvg,
   qttools,
+  qtwayland,
   wrapQtAppsHook,
 }:
 
 stdenv.mkDerivation rec {
   pname = "screengrab";
-  version = "2.10.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = pname;
     rev = version;
-    hash = "sha256-cTDGVNnnjgIiCS/KzEVmTagJvNwDKAP2UrWKwdn3WmE=";
+    hash = "sha256-6cGj3Ijv4DsAdJjcHKUg5et+yYc5miIHHZOTD2D9ASk=";
   };
 
   nativeBuildInputs = [
     cmake
+    lxqt-build-tools
     pkg-config
     perl # needed by LXQtTranslateDesktop.cmake
     qttools
@@ -39,11 +43,13 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     kwindowsystem
+    layer-shell-qt
     libXdmcp
     libpthreadstubs
     libqtxdg
     qtbase
     qtsvg
+    qtwayland
   ];
 
   passthru.updateScript = gitUpdater { };
