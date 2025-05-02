From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] opencv: move `pythonImportsCheckHook` to `nativeCheckInputs`
Date: Fri, 02 May 2025 13:26:47 +0000
Message-ID: <403629.patch.4d9dcf7ac28d@nixpkgs.nixlore.dev>
In-Reply-To: <403629@nixpkgs.nixlore.dev>
References: <403629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403629/commits/4d9dcf7ac28df61c272b01017c21cff24ed205be
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no reason to have a checkPhase input in `nativeBuildInputs` when
`nativeCheckInputs` exists.
---
 pkgs/development/libraries/opencv/4.x.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 478c74413d5d..5ad02514f31c 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -449,20 +449,21 @@ effectiveStdenv.mkDerivation {
       pkg-config
       unzip
     ]
-    ++ optionals enablePython (
-      [
-        pythonPackages.pip
-        pythonPackages.wheel
-        pythonPackages.setuptools
-      ]
-      ++ optionals (effectiveStdenv.buildPlatform.canExec effectiveStdenv.hostPlatform) [
-        pythonPackages.pythonImportsCheckHook
-      ]
-    )
+    ++ optionals enablePython [
+      pythonPackages.pip
+      pythonPackages.wheel
+      pythonPackages.setuptools
+    ]
     ++ optionals enableCuda [
       cudaPackages.cuda_nvcc
     ];
 
+  nativeCheckInputs =
+    optionals (enablePython && effectiveStdenv.buildPlatform.canExec effectiveStdenv.hostPlatform)
+      [
+        pythonPackages.pythonImportsCheckHook
+      ];
+
   # Configure can't find the library without this.
   OpenBLAS_HOME = optionalString withOpenblas openblas_.dev;
   OpenBLAS = optionalString withOpenblas openblas_;
