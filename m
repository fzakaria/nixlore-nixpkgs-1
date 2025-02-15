From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] harmony-music: add update script
Date: Sat, 15 Feb 2025 17:55:35 +0000
Message-ID: <382371.patch.d84c019511b0@nixpkgs.nixlore.dev>
In-Reply-To: <382371@nixpkgs.nixlore.dev>
References: <382371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382371/commits/d84c019511b0700c3bf984228d600f60c1bac51c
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
