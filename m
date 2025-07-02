From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.breeze-icons: fix cross compilation
Date: Wed, 02 Jul 2025 11:29:58 +0000
Message-ID: <421756.patch.8d548a27b365@nixpkgs.nixlore.dev>
In-Reply-To: <421756@nixpkgs.nixlore.dev>
References: <421756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421756/commits/8d548a27b3650be644bc22f350a39b2d1c996e2f
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/kde/frameworks/breeze-icons/default.nix | 21 ++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/kde/frameworks/breeze-icons/default.nix b/pkgs/kde/frameworks/breeze-icons/default.nix
index 43dd077fe533..562ba446ad58 100644
--- a/pkgs/kde/frameworks/breeze-icons/default.nix
+++ b/pkgs/kde/frameworks/breeze-icons/default.nix
@@ -3,14 +3,21 @@
   python3,
   libxml2,
   qtsvg,
+  buildPackages,
+  stdenv,
+  lib,
 }:
 mkKdeDerivation {
   pname = "breeze-icons";
 
-  extraNativeBuildInputs = [
-    (python3.withPackages (ps: [ ps.lxml ]))
-    libxml2
-  ];
+  extraNativeBuildInputs =
+    [
+      (python3.withPackages (ps: [ ps.lxml ]))
+      libxml2
+    ]
+    ++ lib.optional (
+      stdenv.system != buildPackages.stdenv.system
+    ) buildPackages.kdePackages.breeze-icons.devtools;
 
   # This package contains an SVG icon theme and an API forcing its use
   extraPropagatedBuildInputs = [
@@ -20,6 +27,12 @@ mkKdeDerivation {
   # lots of icons, takes forever, does absolutely nothing
   dontStrip = true;
 
+  postInstall = ''
+    mkdir -p $devtools/bin
+    install -m755 bin/generate-symbolic-dark $devtools/bin/generate-symbolic-dark
+    install -m755 bin/qrcAlias $devtools/bin/qrcAlias
+  '';
+
   # known upstream issue: https://invent.kde.org/frameworks/breeze-icons/-/commit/135e59fb4395c1779a52ab113cc70f7baa53fd5d
   dontCheckForBrokenSymlinks = true;
 }
