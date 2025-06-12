From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pan-bindings: update to version 1.1.1
Date: Thu, 12 Jun 2025 06:05:47 +0000
Message-ID: <416052.patch.7273f78b3673@nixpkgs.nixlore.dev>
In-Reply-To: <416052@nixpkgs.nixlore.dev>
References: <416052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416052/commits/7273f78b36735d5bc7ab326b6ad192777947cc57
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pan-bindings/package.nix | 28 ++++++++++++++++++------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pa/pan-bindings/package.nix b/pkgs/by-name/pa/pan-bindings/package.nix
index 904d5e59e548..555cb8cf1d8a 100644
--- a/pkgs/by-name/pa/pan-bindings/package.nix
+++ b/pkgs/by-name/pa/pan-bindings/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   buildGoModule,
   cmake,
   ncurses,
@@ -9,19 +10,23 @@
 }:
 
 let
-  version = "unstable-2024-03-03";
+  version = "1.1.1";
   src = fetchFromGitHub {
     owner = "lschulz";
     repo = "pan-bindings";
-    rev = "4361d30f1c5145a70651c259f2d56369725b0d15";
-    hash = "sha256-0WxrgXTCM+BwGcjjWBBKiZawje2yxB5RRac6Sk5t3qc=";
+    tag = "v${version}";
+    hash = "sha256-FpjbfmJwCx+aZxipE1QQTgOlXHtv2VkIKWSMQylr+WM=";
   };
   goDeps = (
     buildGoModule {
       name = "pan-bindings-goDeps";
       inherit src version;
+      prePatch = ''
+        # can be removed once https://github.com/NixOS/nixpkgs/pull/414434 is fully merged
+        substituteInPlace go/go.mod --replace-fail "toolchain go1.24.4" "toolchain go1.24.3"
+      '';
       modRoot = "go";
-      vendorHash = "sha256-7EitdEJTRtiM29qmVnZUM6w68vCBI8mxZhCA7SnAxLA=";
+      vendorHash = "sha256-3MybV76pHDnKgN2ENRgsyAvynXQctv0fJcRGzesmlww=";
     }
   );
 in
@@ -36,13 +41,22 @@ stdenv.mkDerivation {
     "-DBUILD_EXAMPLES=0"
   ];
 
-  patchPhase = ''
-    runHook prePatch
+  prePatch = ''
     export HOME=$TMP
     cp -r --reflink=auto ${goDeps.goModules} go/vendor
-    runHook postPatch
+    # can be removed once https://github.com/NixOS/nixpkgs/pull/414434 is fully merged
+    substituteInPlace go/go.mod --replace-fail "toolchain go1.24.4" "toolchain go1.24.3"
   '';
 
+  patches = [
+    # can be removed in the next release when the pull request is merged or the build issue otherwise resolved
+    (fetchpatch2 {
+      name = "fix-darwin-build";
+      url = "https://patch-diff.githubusercontent.com/raw/lschulz/pan-bindings/pull/4.patch";
+      hash = "sha256-0/lg3TxSosELtKycn+oJtK0JBDFQrQBbwUPu2ah9lgI=";
+    })
+  ];
+
   buildInputs = [
     ncurses
     asio
