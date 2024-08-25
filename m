From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.ghostwriter: add missing dependencies
Date: Sun, 25 Aug 2024 03:17:32 +0000
Message-ID: <337156.patch.166e8c329939@nixpkgs.nixlore.dev>
In-Reply-To: <337156@nixpkgs.nixlore.dev>
References: <337156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337156/commits/166e8c32993987ad527871a7b7c5eeeec7f6b3df
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/ghostwriter/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/kde/gear/ghostwriter/default.nix b/pkgs/kde/gear/ghostwriter/default.nix
index 273e805549e7..1c63eb2a9f93 100644
--- a/pkgs/kde/gear/ghostwriter/default.nix
+++ b/pkgs/kde/gear/ghostwriter/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkKdeDerivation,
   qtsvg,
   qttools,
@@ -8,11 +9,26 @@
   pkg-config,
   hunspell,
   kdoctools,
+  pandoc,
+  multimarkdown,
+  cmark,
 }:
 mkKdeDerivation {
   pname = "ghostwriter";
 
   extraNativeBuildInputs = [pkg-config];
   extraBuildInputs = [qtsvg qttools qtwebchannel qtwebengine qt5compat kdoctools hunspell];
+
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      cmark
+      multimarkdown
+      pandoc
+    ])
+  ];
+
   meta.mainProgram = "ghostwriter";
 }
