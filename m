From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flameshot: update cmake options
Date: Thu, 22 Aug 2024 23:32:55 +0000
Message-ID: <336647.patch.f97875026ab7@nixpkgs.nixlore.dev>
In-Reply-To: <336647@nixpkgs.nixlore.dev>
References: <336647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336647/commits/f97875026ab7e727f88644c77ad7df8858681a58
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Only enable Wayland options on Linux
- Disable update checker
- Add support to build with the monochrome icon
---
 pkgs/by-name/fl/flameshot/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
index e513191a4535..287225141bfb 100644
--- a/pkgs/by-name/fl/flameshot/package.nix
+++ b/pkgs/by-name/fl/flameshot/package.nix
@@ -9,6 +9,7 @@
   makeBinaryWrapper,
   nix-update-script,
   enableWlrSupport ? false,
+  enableMonochromeIcon ? false,
 }:
 
 stdenv.mkDerivation {
@@ -33,10 +34,15 @@ stdenv.mkDerivation {
     })
   ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "USE_WAYLAND_CLIPBOARD" true)
-    (lib.cmakeBool "USE_WAYLAND_GRIM" enableWlrSupport)
-  ];
+  cmakeFlags =
+    [
+      (lib.cmakeBool "DISABLE_UPDATE_CHECKER" true)
+      (lib.cmakeBool "USE_MONOCHROME_ICON" enableMonochromeIcon)
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      (lib.cmakeBool "USE_WAYLAND_CLIPBOARD" true)
+      (lib.cmakeBool "USE_WAYLAND_GRIM" enableWlrSupport)
+    ];
 
   nativeBuildInputs = [
     cmake
