From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openusd: propagate dependency opengl
Date: Sat, 07 Jun 2025 19:15:37 +0000
Message-ID: <414827.patch.044563c8a994@nixpkgs.nixlore.dev>
In-Reply-To: <414827@nixpkgs.nixlore.dev>
References: <414827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414827/commits/044563c8a994e2a2e32765caf993ee0904e317ab
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openusd/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index 073a4b1145fc..79261e4bd95e 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -72,6 +72,12 @@ buildPythonPackage rec {
       url = "https://github.com/PixarAnimationStudios/OpenUSD/commit/9ea3bc1ab550ec46c426dab04292d9667ccd2518.patch?full_index=1";
       hash = "sha256-QjA3kjUDsSleUr+S/bQLb+QK723SNFvnmRPT+ojjgq8=";
     })
+    (fetchpatch {
+      # https://github.com/PixarAnimationStudios/OpenUSD/pull/3648
+      name = "propagate-dependencies-opengl.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/usd/-/raw/41469f20113d3550c5b42e67d1139dedc1062b8c/usd-find-dependency-OpenGL.patch?full_index=1";
+      hash = "sha256-aUWGKn365qov0ttGOq5GgNxYGIGZ4DfmeMJfakbOugQ=";
+    })
   ];
 
   env.OSL_LOCATION = "${osl}";
@@ -125,7 +131,6 @@ buildPythonPackage rec {
       tbb
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libGL
       libX11
       libXt
     ]
@@ -142,6 +147,9 @@ buildPythonPackage rec {
       pyopengl
       distutils
     ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libGL
+    ]
     ++ lib.optionals (withTools || withUsdView) [
       pyside-tools-uic
       pyside6
