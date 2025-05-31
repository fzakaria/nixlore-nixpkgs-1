From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xfce.xfmpc: 0.3.2 -> 0.4.0
Date: Sat, 31 May 2025 16:02:08 +0000
Message-ID: <412702.patch.9e6bd241b241@nixpkgs.nixlore.dev>
In-Reply-To: <412702@nixpkgs.nixlore.dev>
References: <412702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412702/commits/9e6bd241b241ab0b7f4ccaa61293588d51311a0c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfmpc/-/compare/xfmpc-0.3.2...xfmpc-0.4.0
---
 .../xfce/applications/xfmpc/default.nix       | 42 +++++++++++++++----
 1 file changed, 35 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfmpc/default.nix b/pkgs/desktops/xfce/applications/xfmpc/default.nix
index 4d8bf6bee25d..697ae6453a50 100644
--- a/pkgs/desktops/xfce/applications/xfmpc/default.nix
+++ b/pkgs/desktops/xfce/applications/xfmpc/default.nix
@@ -1,39 +1,67 @@
 {
+  stdenv,
   lib,
-  mkXfceDerivation,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
   vala,
+  wrapGAppsHook3,
   libxfce4util,
   libxfce4ui,
   gtk3,
   glib,
   libmpd,
+  gitUpdater,
 }:
 
-mkXfceDerivation rec {
-  category = "apps";
+stdenv.mkDerivation (finalAttrs: {
   pname = "xfmpc";
-  version = "0.3.2";
-  sha256 = "sha256-V5YHvhcWv6IUPe8W1VtuPagj3uU3s+ikgu3ZnRF48O4=";
+  version = "0.4.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfmpc";
+    tag = "xfmpc-${finalAttrs.version}";
+    hash = "sha256-fYK8JbWFnkzFpgfmSHa6usnlke4G7pxmdSm7kEQsL5M=";
+  };
+
+  strictDeps = true;
 
   nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
     vala
-    libxfce4util
+    wrapGAppsHook3
     # Needed both here and in buildInputs for cross compilation to work
+    # as they failed to find native vapigen and thus not building the
+    # *.vapi files (this should be fixed when these libraries are built
+    # with meson).
     libxfce4ui
+    libxfce4util
   ];
+
   buildInputs = [
     gtk3
     glib
     libxfce4ui
+    libxfce4util
     libmpd
   ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "xfmpc-"; };
+
   meta = with lib; {
     description = "MPD client written in GTK";
     homepage = "https://docs.xfce.org/apps/xfmpc/start";
     changelog = "https://gitlab.xfce.org/apps/xfmpc/-/blob/xfmpc-${version}/NEWS";
+    license = licenses.gpl2Plus;
     maintainers = with maintainers; [ doronbehar ];
     teams = [ teams.xfce ];
     mainProgram = "xfmpc";
   };
-}
+})
