From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] budgie-media-player-applet: ensure updateScript & meta.changelog
Date: Mon, 15 Jul 2024 15:38:12 +0000
Message-ID: <327402.patch.ec4ac2bffc45@nixpkgs.nixlore.dev>
In-Reply-To: <327402@nixpkgs.nixlore.dev>
References: <327402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327402/commits/ec4ac2bffc45829ca972e22460dee1aadc6b8a98
X-GitHub-Login: Montmorency
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budgie-media-player-applet/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bu/budgie-media-player-applet/package.nix b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
index 37e2429ac2c7..ee883480d3cb 100644
--- a/pkgs/by-name/bu/budgie-media-player-applet/package.nix
+++ b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
@@ -5,6 +5,7 @@
   glib,
   meson,
   ninja,
+  nix-update-script,
   python3Packages,
 }:
 
@@ -41,9 +42,14 @@ stdenv.mkDerivation (finalAttrs: {
     patchPythonScript "$out/lib/budgie-desktop/plugins/budgie-media-player-applet/applet.py"
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Media Control Applet for the Budgie Panel";
     homepage = "https://github.com/zalesyc/budgie-media-player-applet";
+    changelog = "https://github.com/zalesyc/budgie-media-player-applet/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = lib.teams.budgie.members;
