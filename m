From: "NixOS" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tart: 2.4.3 -> 2.5.0
Date: Mon, 08 Jan 2024 17:58:40 +0000
Message-ID: <279648.patch.63cd0801778d@nixpkgs.nixlore.dev>
In-Reply-To: <279648@nixpkgs.nixlore.dev>
References: <279648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279648/commits/63cd0801778d85b6da77d5c004c4365887055b74
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/tart/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/tart/default.nix b/pkgs/applications/virtualization/tart/default.nix
index 29f84ba691d7..1389cd676e2c 100644
--- a/pkgs/applications/virtualization/tart/default.nix
+++ b/pkgs/applications/virtualization/tart/default.nix
@@ -10,11 +10,17 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tart";
-  version = "2.4.3";
+  version = "2.5.0";
 
-  src = fetchurl {
-    url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart.tar.gz";
-    sha256 = "sha256-cXisvF+W/Uxe3Q0ZRhkvF13UWXxbsIQSzG172lzwruo=";
+  src = let
+    binaryTarget = "arm64";
+    throwError = throw "Unknown target ${binaryTarget} for tart package!";
+    hash = {
+        "arm64" = "sha256-wQBvMRsywYiqi65RrtqCKEsOVCdnL3KfR8VTj+7/uA8=";
+    }.${binaryTarget} or throwError;
+  in fetchurl {
+      url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart-${binaryTarget}.tar.gz";
+      inherit hash;
   };
   sourceRoot = ".";
 
