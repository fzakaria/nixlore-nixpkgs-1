From: "Savchenko Dmitriy" <apicalium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-cola: added .desktop file and icon
Date: Wed, 30 Apr 2025 10:05:16 +0000
Message-ID: <403012.patch.5bd8b1082f6b@nixpkgs.nixlore.dev>
In-Reply-To: <403012@nixpkgs.nixlore.dev>
References: <403012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403012/commits/5bd8b1082f6b58f9adb8640a4c080054e4d582df
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-cola was missing its bubbles icon and was
displayed inconsistently in desktop environments
---
 pkgs/by-name/gi/git-cola/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-cola/package.nix b/pkgs/by-name/gi/git-cola/package.nix
index ee9ef77c5dc2..caf300283fa0 100644
--- a/pkgs/by-name/gi/git-cola/package.nix
+++ b/pkgs/by-name/gi/git-cola/package.nix
@@ -7,6 +7,8 @@
   git,
   qt5,
   versionCheckHook,
+  copyDesktopItems,
+  imagemagick,
   nix-update-script,
 }:
 
@@ -38,7 +40,8 @@ python3Packages.buildPythonApplication rec {
     gettext
     qt5.wrapQtAppsHook
     python3Packages.setuptools-scm
-  ];
+    imagemagick
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ copyDesktopItems ];
 
   nativeCheckInputs = [
     git
@@ -57,6 +60,19 @@ python3Packages.buildPythonApplication rec {
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
+  desktopItems = [
+    "share/applications/git-cola-folder-handler.desktop"
+    "share/applications/git-cola.desktop"
+    "share/applications/git-dag.desktop"
+  ];
+
+  postInstall = ''
+    for i in 16 24 48 64 96 128 256 512; do
+      mkdir -p $out/share/icons/hicolor/''${i}x''${i}/apps
+      magick cola/icons/git-cola.svg -background none -resize ''${i}x''${i} $out/share/icons/hicolor/''${i}x''${i}/apps/${pname}.png
+    done
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
