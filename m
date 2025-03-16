From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixVersions.nix_2_26: Apply nix#12557 use correct stdenv
Date: Sun, 16 Mar 2025 20:12:46 +0000
Message-ID: <390479.patch.47a81db5e619@nixpkgs.nixlore.dev>
In-Reply-To: <390479@nixpkgs.nixlore.dev>
References: <390479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390479/commits/47a81db5e619e4271f105bb67e713f5d16e3e8a5
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nix/pull/12557

(cherry picked from commit e4d9c996fb3b7598cbc302ee3c8517a0c315b7ec)
---
 .../nix/vendor/2_26/componentized.nix                  |  1 -
 .../nix/vendor/2_26/packaging/components.nix           | 10 +++++++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
index 6889ff1edad0..6ad95233f879 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
+++ b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
@@ -31,7 +31,6 @@ let
             officialRelease
             pkgs
             src
-            stdenv
             ;
         };
       };
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix b/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
index b964bd3f28e6..38af5a5c6a1d 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
+++ b/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
@@ -2,7 +2,6 @@
   lib,
   pkgs,
   src,
-  stdenv,
   officialRelease,
 }:
 
@@ -12,6 +11,15 @@ let
   inherit (scope)
     callPackage
     ;
+  inherit
+    (scope.callPackage (
+      { stdenv }:
+      {
+        inherit stdenv;
+      }
+    ) { })
+    stdenv
+    ;
   inherit (pkgs.buildPackages)
     meson
     ninja
