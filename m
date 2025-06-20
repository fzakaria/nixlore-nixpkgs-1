From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carla: pin python to 3.12
Date: Fri, 20 Jun 2025 11:28:05 +0000
Message-ID: <418409.patch.874bd17a3dab@nixpkgs.nixlore.dev>
In-Reply-To: <418409@nixpkgs.nixlore.dev>
References: <418409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418409/commits/874bd17a3dab4f84d458f993f36de04f4173707e
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

carla has a dependency chain
carla -> python3Packages.pyliblo -> python3Packages.cython_0
the last of which is not compatible with python 3.13.
---
 pkgs/applications/audio/carla/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
index 7748d68206e7..100ba5d2efeb 100644
--- a/pkgs/applications/audio/carla/default.nix
+++ b/pkgs/applications/audio/carla/default.nix
@@ -10,7 +10,7 @@
   libpulseaudio,
   libsndfile,
   pkg-config,
-  python3Packages,
+  python312Packages,
   which,
   gtk2 ? null,
   gtk3 ? null,
@@ -37,14 +37,14 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    python3Packages.wrapPython
+    python312Packages.wrapPython
     pkg-config
     which
     wrapQtAppsHook
   ];
 
   pythonPath =
-    with python3Packages;
+    with python312Packages;
     [
       rdflib
       pyliblo
