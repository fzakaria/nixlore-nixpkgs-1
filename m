From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sly: add update script
Date: Sun, 05 Jan 2025 16:32:51 +0000
Message-ID: <371177.patch.202622e373dd@nixpkgs.nixlore.dev>
In-Reply-To: <371177@nixpkgs.nixlore.dev>
References: <371177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371177/commits/202622e373ddba7bc55a1bc60cbf54a060dce1d2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/sly/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/sl/sly/package.nix b/pkgs/by-name/sl/sly/package.nix
index 9df1864611ad..6916848facef 100644
--- a/pkgs/by-name/sl/sly/package.nix
+++ b/pkgs/by-name/sl/sly/package.nix
@@ -2,6 +2,11 @@
   lib,
   fetchFromGitHub,
   flutter327,
+  runCommand,
+  yq,
+  sly,
+  _experimental-update-script-combinators,
+  gitUpdater,
 }:
 flutter327.buildFlutterApplication rec {
   pname = "sly";
@@ -21,6 +26,22 @@ flutter327.buildFlutterApplication rec {
     install -Dm0644 ./packaging/linux/page.kramo.Sly.desktop $out/share/applications/sly.desktop
   '';
 
+  passthru = {
+    pubspecSource =
+      runCommand "pubspec.lock.json"
+        {
+          buildInputs = [ yq ];
+          inherit (sly) src;
+        }
+        ''
+          cat $src/pubspec.lock | yq > $out
+        '';
+    updateScript = _experimental-update-script-combinators.sequence [
+      (gitUpdater { rev-prefix = "v"; })
+      (_experimental-update-script-combinators.copyAttrOutputToFile "sly.pubspecSource" ./pubspec.lock.json)
+    ];
+  };
+
   meta = {
     description = "Friendly image editor";
     homepage = "https://github.com/kra-mo/Sly";
