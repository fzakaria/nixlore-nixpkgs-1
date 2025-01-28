From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.xfdesktop: Backport monitor chooser UI resource path fix
Date: Tue, 28 Jan 2025 16:04:29 +0000
Message-ID: <377582.patch.9ea3d39e33b6@nixpkgs.nixlore.dev>
In-Reply-To: <377582@nixpkgs.nixlore.dev>
References: <377582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377582/commits/9ea3d39e33b61301aa958ecf43fa968bd188134a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes "crash when connecting external monitor".
---
 pkgs/desktops/xfce/core/xfdesktop/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/xfce/core/xfdesktop/default.nix b/pkgs/desktops/xfce/core/xfdesktop/default.nix
index ab6900c28e1f..0f6e6ef70ee3 100644
--- a/pkgs/desktops/xfce/core/xfdesktop/default.nix
+++ b/pkgs/desktops/xfce/core/xfdesktop/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   mkXfceDerivation,
+  fetchpatch,
   exo,
   gtk3,
   libxfce4ui,
@@ -21,6 +22,15 @@ mkXfceDerivation {
 
   sha256 = "sha256-80g3lk1TkQI0fbYf2nXs36TrPlaGTHgH6k/TGOzRd3w=";
 
+  patches = [
+    # Fix monitor chooser UI resource path
+    # https://gitlab.xfce.org/xfce/xfdesktop/-/merge_requests/181
+    (fetchpatch {
+      url = "https://gitlab.xfce.org/xfce/xfdesktop/-/commit/699e21b062f56bdc0db192bfe036420b2618612e.patch";
+      hash = "sha256-YTtXF+OJMHn6KY2xui1qGZ04np9a60asne+8ZS/dujs=";
+    })
+  ];
+
   buildInputs = [
     exo
     gtk3
