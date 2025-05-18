From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] botan: use libcxx when building statically
Date: Sun, 18 May 2025 13:38:42 +0000
Message-ID: <408391.patch.550c926a3a49@nixpkgs.nixlore.dev>
In-Reply-To: <408391@nixpkgs.nixlore.dev>
References: <408391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408391/commits/550c926a3a49f6c809e0f93d4b06a4548c036de7
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

botan only works whne building statically with libcxx. Otherwise it
fails at the linking stage. This re-enables the CLI and tests even in
the static case and makes it actually work when you try to use it.
---
 pkgs/development/libraries/botan/default.nix | 10 ++++------
 pkgs/top-level/all-packages.nix              |  6 +++++-
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index 60faf077e535..3a380d01e3b1 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -75,12 +75,10 @@ let
         ];
 
       buildTargets =
-        lib.optionals finalAttrs.finalPackage.doCheck [ "tests" ]
+        [ "cli" ]
+        ++ lib.optionals finalAttrs.finalPackage.doCheck [ "tests" ]
         ++ lib.optionals static [ "static" ]
-        ++ lib.optionals (!static) [
-          "cli"
-          "shared"
-        ];
+        ++ lib.optionals (!static) [ "shared" ];
 
       botanConfigureFlags =
         [
@@ -133,7 +131,7 @@ let
         ln -s botan-*.pc botan.pc || true
       '';
 
-      doCheck = !static;
+      doCheck = true;
 
       meta = with lib; {
         description = "Cryptographic algorithms library";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43c0e54c3637..afbd0bf98537 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7847,7 +7847,11 @@ with pkgs;
 
   boost = boost187;
 
-  inherit (callPackages ../development/libraries/botan { })
+  inherit
+    (callPackages ../development/libraries/botan {
+      # botan3 only sensibly works with libcxxStdenv when building static binaries
+      stdenv = if stdenv.hostPlatform.isStatic then buildPackages.libcxxStdenv else stdenv;
+    })
     botan2
     botan3
     ;
