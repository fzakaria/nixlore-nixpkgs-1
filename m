From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jhentai: add update script
Date: Sat, 01 Feb 2025 00:19:43 +0000
Message-ID: <378383.patch.75d3f50ac9f8@nixpkgs.nixlore.dev>
In-Reply-To: <378383@nixpkgs.nixlore.dev>
References: <378383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378383/commits/75d3f50ac9f8c42dd565a6d264b589b2ba5557db
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jh/jhentai/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/jh/jhentai/package.nix b/pkgs/by-name/jh/jhentai/package.nix
index 8c75ac4d5e61..e7c57a6c59eb 100644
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
