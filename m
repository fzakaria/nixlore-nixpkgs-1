From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jhentai: add update script
Date: Thu, 12 Dec 2024 15:46:10 +0000
Message-ID: <364636.patch.ad7d3ba02328@nixpkgs.nixlore.dev>
In-Reply-To: <364636@nixpkgs.nixlore.dev>
References: <364636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364636/commits/ad7d3ba023289f50ca50c26a63980f947c23fbc8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jh/jhentai/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/jh/jhentai/package.nix b/pkgs/by-name/jh/jhentai/package.nix
index d13df30623fd..b9cb64906573 100644
--- a/pkgs/by-name/jh/jhentai/package.nix
+++ b/pkgs/by-name/jh/jhentai/package.nix
@@ -4,6 +4,11 @@
   fetchFromGitHub,
   flutter324,
   webkitgtk_4_1,
+  runCommand,
+  yq,
+  jhentai,
+  _experimental-update-script-combinators,
+  gitUpdater,
 }:
 
 flutter324.buildFlutterApplication rec {
@@ -61,6 +66,22 @@ flutter324.buildFlutterApplication rec {
     --prefix LD_LIBRARY_PATH : $out/app/jhentai/lib
   '';
 
+  passthru = {
+    pubspecSource =
+      runCommand "pubspec.lock.json"
+        {
+          buildInputs = [ yq ];
+          inherit (jhentai) src;
+        }
+        ''
+          cat $src/pubspec.lock | yq > $out
+        '';
+    updateScript = _experimental-update-script-combinators.sequence [
+      (gitUpdater { rev-prefix = "v"; })
+      (_experimental-update-script-combinators.copyAttrOutputToFile "jhentai.pubspecSource" ./pubspec.lock.json)
+    ];
+  };
+
   meta = {
     description = "Cross-platform manga app made for e-hentai & exhentai by Flutter";
     homepage = "https://github.com/jiangtian616/JHenTai";
