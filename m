From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xfce.gigolo: 0.5.4 -> 0.6.0
Date: Wed, 28 May 2025 15:55:23 +0000
Message-ID: <411782.patch.1b0cc31e5342@nixpkgs.nixlore.dev>
In-Reply-To: <411782@nixpkgs.nixlore.dev>
References: <411782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411782/commits/1b0cc31e5342807165d03f0e016f7698f9f4355b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/gigolo/-/compare/gigolo-0.5.4...gigolo-0.6.0
---
 .../xfce/applications/gigolo/default.nix      | 44 ++++++++++++++-----
 1 file changed, 34 insertions(+), 10 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/gigolo/default.nix b/pkgs/desktops/xfce/applications/gigolo/default.nix
index 26159f534861..18ea497cbfb7 100644
--- a/pkgs/desktops/xfce/applications/gigolo/default.nix
+++ b/pkgs/desktops/xfce/applications/gigolo/default.nix
@@ -1,27 +1,51 @@
 {
+  stdenv,
   lib,
-  mkXfceDerivation,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
   gtk3,
   glib,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "apps";
+stdenv.mkDerivation (finalAttrs: {
   pname = "gigolo";
-  version = "0.5.4";
-  odd-unstable = false;
+  version = "0.6.0";
 
-  sha256 = "sha256-gRv1ZQLgwwzFERnco2Dm2PkT/BNDIZU6fX+HdhiRCJk=";
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "gigolo";
+    tag = "gigolo-${finalAttrs.version}";
+    hash = "sha256-tyFjVvtDE25y6rnmlESdl8s/GdyHGqbn2Dn/ymIIgWs=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    glib # glib-compile-resources
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
 
   buildInputs = [
     gtk3
     glib
   ];
 
-  meta = with lib; {
+  passthru.updateScript = gitUpdater { rev-prefix = "gigolo-"; };
+
+  meta = {
     description = "Frontend to easily manage connections to remote filesystems";
+    homepage = "https://gitlab.xfce.org/apps/gigolo";
+    license = lib.licenses.gpl2Plus;
     mainProgram = "gigolo";
-    license = with licenses; [ gpl2Only ];
-    teams = [ teams.xfce ];
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
   };
-}
+})
