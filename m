From: "ash" <ash@sorrel.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vorta: fix icons
Date: Mon, 10 Feb 2025 17:22:46 +0000
Message-ID: <380945.patch.298a47d4af43@nixpkgs.nixlore.dev>
In-Reply-To: <380945@nixpkgs.nixlore.dev>
References: <380945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380945/commits/298a47d4af43e388dfc306753ef3d306802dc20e
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/vorta/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
index 51991069e0c4..90fc8730176c 100644
--- a/pkgs/applications/backup/vorta/default.nix
+++ b/pkgs/applications/backup/vorta/default.nix
@@ -9,6 +9,7 @@
   versionCheckHook,
   makeFontsConf,
   qtbase,
+  qtsvg,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -27,9 +28,13 @@ python3Packages.buildPythonApplication rec {
     wrapQtAppsHook
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    qtwayland
-  ];
+  buildInputs =
+    [
+      qtsvg
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      qtwayland
+    ];
 
   build-system = with python3Packages; [
     setuptools
