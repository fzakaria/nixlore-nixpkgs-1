From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jhentai: add update script
Date: Sat, 15 Feb 2025 19:27:32 +0000
Message-ID: <382396.patch.17fc5802b343@nixpkgs.nixlore.dev>
In-Reply-To: <382396@nixpkgs.nixlore.dev>
References: <382396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382396/commits/17fc5802b343840a2106efe4ebeabbabd4ecaf6e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jh/jhentai/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/jh/jhentai/package.nix b/pkgs/by-name/jh/jhentai/package.nix
index f3243b9b4f68..29dd05aaec5e 100644
--- a/pkgs/by-name/jh/jhentai/package.nix
+++ b/pkgs/by-name/jh/jhentai/package.nix
@@ -5,6 +5,11 @@
   flutter,
   pkg-config,
   webkitgtk_4_1,
+  runCommand,
+  yq,
+  jhentai,
+  _experimental-update-script-combinators,
+  gitUpdater,
 }:
 flutter.buildFlutterApplication rec {
   pname = "jhentai";
@@ -58,6 +63,22 @@ flutter.buildFlutterApplication rec {
     --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib"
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
