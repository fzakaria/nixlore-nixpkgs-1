From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xfce.xfce4-terminal: 1.1.4 -> 1.1.5
Date: Fri, 28 Mar 2025 13:47:28 +0000
Message-ID: <394009.patch.d6751d12bcb3@nixpkgs.nixlore.dev>
In-Reply-To: <394009@nixpkgs.nixlore.dev>
References: <394009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394009/commits/d6751d12bcb32c952b4f4b329fe0b715bec6b2c5
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-terminal/-/compare/xfce4-terminal-1.1.4...xfce4-terminal-1.1.5

Meson is now the preferred build system.
---
 .../applications/xfce4-terminal/default.nix   | 57 +++++++++++++------
 1 file changed, 41 insertions(+), 16 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfce4-terminal/default.nix b/pkgs/desktops/xfce/applications/xfce4-terminal/default.nix
index 0d6277a0d8e0..f6acb93dd3a3 100644
--- a/pkgs/desktops/xfce/applications/xfce4-terminal/default.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-terminal/default.nix
@@ -1,50 +1,75 @@
 {
+  stdenv,
   lib,
-  mkXfceDerivation,
+  fetchFromGitLab,
+  docbook_xml_dtd_45,
+  docbook_xsl,
   glib,
+  libxslt, # xsltproc
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
   gtk3,
   gtk-layer-shell,
+  libutempter,
   libX11,
   libxfce4ui,
+  pcre2,
   vte,
   xfconf,
-  pcre2,
-  libxslt,
-  docbook_xml_dtd_45,
-  docbook_xsl,
   nixosTests,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "apps";
+stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-terminal";
-  version = "1.1.4";
-  odd-unstable = false;
+  version = "1.1.5";
 
-  sha256 = "sha256-WrmffY8kC9tBorvtEb8q6DmHKX5d7HnvbxtBbpy4LJs=";
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfce4-terminal";
+    tag = "xfce4-terminal-${finalAttrs.version}";
+    hash = "sha256-qNXrxUjmuY6+k95/zcOu1/CUfhb1u0Ca91aFD3c4uoc=";
+  };
+
+  strictDeps = true;
 
   nativeBuildInputs = [
-    libxslt
     docbook_xml_dtd_45
     docbook_xsl
+    glib # glib-mkenums
+    libxslt # xsltproc
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
   ];
 
   buildInputs = [
     glib
     gtk3
     gtk-layer-shell
+    libutempter
     libX11
     libxfce4ui
+    pcre2
     vte
     xfconf
-    pcre2
   ];
 
-  passthru.tests.test = nixosTests.terminal-emulators.xfce4-terminal;
+  passthru = {
+    tests.test = nixosTests.terminal-emulators.xfce4-terminal;
+    updateScript = gitUpdater { rev-prefix = "xfce4-terminal-"; };
+  };
 
-  meta = with lib; {
+  meta = {
     description = "Modern terminal emulator";
-    maintainers = with maintainers; [ ] ++ teams.xfce.members;
+    homepage = "https://gitlab.xfce.org/apps/xfce4-terminal";
+    license = lib.licenses.gpl2Plus;
     mainProgram = "xfce4-terminal";
+    maintainers = lib.teams.xfce.members;
+    platforms = lib.platforms.linux;
   };
-}
+})
