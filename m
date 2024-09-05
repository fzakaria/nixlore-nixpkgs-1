From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixfmt as told by ci
Date: Thu, 05 Sep 2024 20:24:33 +0000
Message-ID: <339898.patch.0c3ff997a79d@nixpkgs.nixlore.dev>
In-Reply-To: <339898@nixpkgs.nixlore.dev>
References: <339898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339898/commits/0c3ff997a79dc371c05288ec7e1a126d76749101
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../emilua-plugins/beast/default.nix          | 33 ++++++++++++-------
 pkgs/top-level/emilua-plugins.nix             | 15 ++++++---
 2 files changed, 31 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/emilua-plugins/beast/default.nix b/pkgs/development/emilua-plugins/beast/default.nix
index 13adc424bfe2..245170cae710 100644
--- a/pkgs/development/emilua-plugins/beast/default.nix
+++ b/pkgs/development/emilua-plugins/beast/default.nix
@@ -1,12 +1,13 @@
-{ stdenv
-, emilua
-, meson
-, gperf
-, ninja
-, asciidoctor
-, pkg-config
-, fetchFromGitLab
-, gitUpdater
+{
+  stdenv,
+  emilua,
+  meson,
+  gperf,
+  ninja,
+  asciidoctor,
+  pkg-config,
+  fetchFromGitLab,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (self: {
@@ -20,9 +21,17 @@ stdenv.mkDerivation (self: {
     hash = "sha256-HvfEigHJTZelPvHFk22PWxkTFEajHJXfiCndxXHVgq8=";
   };
 
-  buildInputs = [ emilua asciidoctor gperf ];
+  buildInputs = [
+    emilua
+    asciidoctor
+    gperf
+  ];
 
-  nativeBuildInputs = [ meson pkg-config ninja ];
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ];
 
-  passthru.updateScript = gitUpdater {rev-prefix="v";};
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 })
diff --git a/pkgs/top-level/emilua-plugins.nix b/pkgs/top-level/emilua-plugins.nix
index 2d0d3a087589..a4387b18e653 100644
--- a/pkgs/top-level/emilua-plugins.nix
+++ b/pkgs/top-level/emilua-plugins.nix
@@ -1,7 +1,12 @@
-{lib, newScope, pkgs, config }:
+{
+  lib,
+  newScope,
+  pkgs,
+  config,
+}:
 
 emilua:
-  (lib.makeScope newScope (self: {
-    inherit emilua;
-    beast = self.callPackage ../development/emilua-plugins/beast {};
-  }))
+(lib.makeScope newScope (self: {
+  inherit emilua;
+  beast = self.callPackage ../development/emilua-plugins/beast { };
+}))
