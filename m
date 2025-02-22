From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] applet-window-buttons6: fix build with plasma 6.3
Date: Sat, 22 Feb 2025 12:50:26 +0000
Message-ID: <384233.patch.bdc52091a501@nixpkgs.nixlore.dev>
In-Reply-To: <384233@nixpkgs.nixlore.dev>
References: <384233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384233/commits/bdc52091a501bb5ac978d24cb4762f3b6608d22a
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #382742
---
 .../third-party/applet-window-buttons6/default.nix  | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/kde/third-party/applet-window-buttons6/default.nix b/pkgs/kde/third-party/applet-window-buttons6/default.nix
index 282978fbc338..fedbcea33d08 100644
--- a/pkgs/kde/third-party/applet-window-buttons6/default.nix
+++ b/pkgs/kde/third-party/applet-window-buttons6/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   extra-cmake-modules,
+  fetchpatch,
   kcoreaddons,
   kdeclarative,
   kdecoration,
@@ -21,6 +22,18 @@ stdenv.mkDerivation rec {
     hash = "sha256-S7JcDPo4QDqi/RtvreFNoPKwTg14bgaFGsuGSDxs5nM=";
   };
 
+  patches = [
+    # Needed for the new kdecorations3 (part of plasma 6.3) and should no longer be needed with next release.
+    (fetchpatch {
+      url = "https://github.com/moodyhunter/applet-window-buttons6/commit/326382805641d340c9902689b549e4488682f553.patch";
+      hash = "sha256-xlrmA/SSPH41VE7xjYJ8xQ1EVBnE8jMbwnuDSpKWQPM=";
+    })
+    (fetchpatch {
+      url = "https://github.com/moodyhunter/applet-window-buttons6/commit/e27cd7559581e84b559a5da2c7bc6ea5a3f5bf15.patch";
+      hash = "sha256-1GwZh2ZR9+cB+4ggiwsNN1KT5m8tsi/AEGZK0Cx5sdw=";
+    })
+  ];
+
   dontWrapQtApps = true;
 
   nativeBuildInputs = [
