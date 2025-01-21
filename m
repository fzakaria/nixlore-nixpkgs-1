From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harmony-music: add update script
Date: Tue, 21 Jan 2025 21:57:00 +0000
Message-ID: <375647.patch.6d209f2a9748@nixpkgs.nixlore.dev>
In-Reply-To: <375647@nixpkgs.nixlore.dev>
References: <375647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375647/commits/6d209f2a9748cc33773340ab052a73e139e97f3f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harmony-music/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/ha/harmony-music/package.nix b/pkgs/by-name/ha/harmony-music/package.nix
index b1545076e659..b028c51f0577 100644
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
