From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harmony-music: add update script
Date: Sat, 01 Feb 2025 17:57:07 +0000
Message-ID: <378594.patch.4b0077465d83@nixpkgs.nixlore.dev>
In-Reply-To: <378594@nixpkgs.nixlore.dev>
References: <378594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378594/commits/4b0077465d83ce895dbb0e73e955f9673872b563
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harmony-music/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/ha/harmony-music/package.nix b/pkgs/by-name/ha/harmony-music/package.nix
index 313215df9726..8a1533ac8d88 100644
--- a/pkgs/by-name/ha/harmony-music/package.nix
+++ b/pkgs/by-name/ha/harmony-music/package.nix
@@ -8,6 +8,11 @@
   libayatana-appindicator,
   copyDesktopItems,
   mpv,
+  runCommand,
+  _experimental-update-script-combinators,
+  harmony-music,
+  gitUpdater,
+  yq,
 }:
 flutter324.buildFlutterApplication rec {
   pname = "harmony-music";
@@ -70,6 +75,22 @@ flutter324.buildFlutterApplication rec {
     }"
   '';
 
+  passthru = {
+    pubspecSource =
+      runCommand "pubspec.lock.json"
+        {
+          buildInputs = [ yq ];
+          inherit (harmony-music) src;
+        }
+        ''
+          cat $src/pubspec.lock | yq > $out
+        '';
+    updateScript = _experimental-update-script-combinators.sequence [
+      (gitUpdater { rev-prefix = "v"; })
+      (_experimental-update-script-combinators.copyAttrOutputToFile "harmony-music.pubspecSource" ./pubspec.lock.json)
+    ];
+  };
+
   meta = {
     description = "Cross platform App for streaming Music";
     homepage = "https://github.com/anandnet/Harmony-Music";
