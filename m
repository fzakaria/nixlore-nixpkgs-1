From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.primp: add boringssl install phase
Date: Tue, 25 Mar 2025 22:44:21 +0000
Message-ID: <393230.patch.7e88273bc074@nixpkgs.nixlore.dev>
In-Reply-To: <393230@nixpkgs.nixlore.dev>
References: <393230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393230/commits/7e88273bc074cc083aa639c70e4cdad3bbd80855
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/primp/default.nix          | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index 3a7f8da6f22e..3b4071c6606a 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -35,11 +35,11 @@ let
 
     # Remove bazel specific build file to make way for build directory
     # This is a problem on Darwin because of case-insensitive filesystem
-    preBuild =
-      (lib.optionalString stdenv.hostPlatform.isDarwin ''
+    preBuild = (
+      lib.optionalString stdenv.hostPlatform.isDarwin ''
         rm ../BUILD
-      '')
-      + oa.preBuild;
+      ''
+    );
 
     env.NIX_CFLAGS_COMPILE =
       oa.env.NIX_CFLAGS_COMPILE
@@ -54,7 +54,20 @@ let
         ]
       );
 
-    vendorHash = "sha256-06MkjXl0DKFzIH/H+uT9kXsQdPq7qdZh2dlLW/YhJuk=";
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $bin/bin $dev $out/lib
+
+      mv bssl $bin/bin
+
+      mv libssl.a $out/lib
+      mv libcrypto.a $out/lib
+
+      mv ../src/include $dev
+
+      runHook postInstall
+    '';
   });
   # boring-sys expects the static libraries in build/ instead of lib/
   boringssl-wrapper = runCommand "boringssl-wrapper" { } ''
