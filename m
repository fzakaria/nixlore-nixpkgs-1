From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] razergenie: 0.9.0 -> 1.2.0
Date: Mon, 24 Feb 2025 23:23:13 +0000
Message-ID: <384900.patch.95e7bb82fc4e@nixpkgs.nixlore.dev>
In-Reply-To: <384900@nixpkgs.nixlore.dev>
References: <384900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384900/commits/95e7bb82fc4e91a95a7ab4a1c8520e934d0e4061
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/razergenie/default.nix | 51 +++++++++++++++----
 1 file changed, 41 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/razergenie/default.nix b/pkgs/applications/misc/razergenie/default.nix
index 2502acff9d95..04cd8c67714f 100644
--- a/pkgs/applications/misc/razergenie/default.nix
+++ b/pkgs/applications/misc/razergenie/default.nix
@@ -8,36 +8,67 @@
   qtbase,
   qttools,
   wrapQtAppsHook,
-  enableExperimental ? false,
-  includeMatrixDiscovery ? false,
+  cmake,
 }:
 
+let
+  libopenrazer = stdenv.mkDerivation (finalAttrs: {
+    pname = "libopenrazer";
+    version = "0.3.0";
+
+    src = fetchFromGitHub {
+      owner = "z3ntu";
+      repo = "libopenrazer";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-bU8Zsm/hM4HbPcoD191zwxU3x7f0i51evtVeD4jqw0U=";
+    };
+
+    nativeBuildInputs = [
+      pkg-config
+      meson
+      ninja
+    ];
+
+    buildInputs = [
+      qtbase
+      qttools
+    ];
+
+    dontWrapQtApps = true;
+
+    meta = {
+      homepage = "https://github.com/z3ntu/libopenrazer";
+      description = "Qt wrapper around the D-Bus API from OpenRazer";
+      license = lib.licenses.gpl3Plus;
+      platforms = lib.platforms.linux;
+    };
+  });
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "razergenie";
-  version = "0.9.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "z3ntu";
     repo = "RazerGenie";
-    rev = "v${finalAttrs.version}";
-    sha256 = "17xlv26q8sdbav00wdm043449pg2424l3yaf8fvkc9rrlqkv13a4";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kw7/Qf6L63PBuyq3TfgU2iGAKX0qLGiq6JgLnN+3tu4=";
   };
 
+  postUnpack = ''ln -s ${libopenrazer} libopenrazer'';
+
   nativeBuildInputs = [
     pkg-config
     meson
     ninja
+    cmake
     wrapQtAppsHook
   ];
 
   buildInputs = [
     qtbase
     qttools
-  ];
-
-  mesonFlags = [
-    "-Denable_experimental=${lib.boolToString enableExperimental}"
-    "-Dinclude_matrix_discovery=${lib.boolToString includeMatrixDiscovery}"
+    libopenrazer
   ];
 
   meta = {
