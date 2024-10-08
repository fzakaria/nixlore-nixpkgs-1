From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kitsas: add qtwayland build input for linux
Date: Tue, 08 Oct 2024 16:19:56 +0000
Message-ID: <347308.patch.8ad333459945@nixpkgs.nixlore.dev>
In-Reply-To: <347308@nixpkgs.nixlore.dev>
References: <347308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347308/commits/8ad33345994535aa335d6c3ca15805bc70883f2a
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitsas/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix
index 8c2def9fda0e..854c53cc5327 100644
--- a/pkgs/by-name/ki/kitsas/package.nix
+++ b/pkgs/by-name/ki/kitsas/package.nix
@@ -25,13 +25,17 @@ stdenv.mkDerivation rec {
     qt6.wrapQtAppsHook
   ];
 
-  buildInputs = [
-    libzip
-    poppler
-    qt6.qt5compat
-    qt6.qtsvg
-    qt6.qtwebengine
-  ];
+  buildInputs =
+    [
+      libzip
+      poppler
+      qt6.qt5compat
+      qt6.qtsvg
+      qt6.qtwebengine
+    ]
+    ++ lib.optional stdenv.hostPlatform.isLinux [
+      qt6.qtwayland
+    ];
 
   # We use a separate build-dir as otherwise ld seems to get confused between
   # directory and executable name on buildPhase.
