From: "nayeko" <nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sly: add update script
Date: Tue, 28 Jan 2025 14:26:01 +0000
Message-ID: <377568.patch.fd613da75e19@nixpkgs.nixlore.dev>
In-Reply-To: <377568@nixpkgs.nixlore.dev>
References: <377568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377568/commits/fd613da75e194dea71244bffc7a0a47b90a356a5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/sly/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/sl/sly/package.nix b/pkgs/by-name/sl/sly/package.nix
index f03360ebf65d..ad7dc61dfbef 100644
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
@@ -22,6 +27,22 @@ flutter327.buildFlutterApplication rec {
     install -Dm0644 packaging/linux/page.kramo.Sly.desktop $out/share/applications/sly.desktop
   '';
 
+  passthru = {
+    pubspecSource =
+      runCommand "pubspec.lock.json"
+        {
+          nativeBuildInputs = [ yq ];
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
