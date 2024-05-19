From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celeste: fix build on darwin
Date: Sun, 19 May 2024 11:56:02 +0000
Message-ID: <312873.patch.c9df0f27039b@nixpkgs.nixlore.dev>
In-Reply-To: <312873@nixpkgs.nixlore.dev>
References: <312873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312873/commits/c9df0f27039b18cf9f50d430f98f50a391c4ffe5
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/celeste/default.nix           | 15 ++++++++++++++-
 pkgs/top-level/all-packages.nix                   |  4 +++-
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sync/celeste/default.nix b/pkgs/applications/networking/sync/celeste/default.nix
index 1836ebd1e6d9..c4de7f69c599 100644
--- a/pkgs/applications/networking/sync/celeste/default.nix
+++ b/pkgs/applications/networking/sync/celeste/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , rustPlatform
 , fetchFromGitHub
-, substituteAll
 , just
 , pkg-config
 , wrapGAppsHook4
@@ -16,6 +15,8 @@
 , librclone
 , pango
 , rclone
+, Security
+, Foundation
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -47,6 +48,15 @@ rustPlatform.buildRustPackage rec {
     sed -i "#/bin/celeste#d" justfile
   '';
 
+  # Workaround for the gettext-sys issue
+  # https://github.com/Koka/gettext-rs/issues/114
+  env.NIX_CFLAGS_COMPILE = lib.optionalString
+    (
+      stdenv.cc.isClang &&
+      lib.versionAtLeast stdenv.cc.version "16"
+    )
+    "-Wno-error=incompatible-function-pointer-types";
+
   # Cargo.lock is outdated
   preConfigure = ''
     cargo update --offline
@@ -71,6 +81,9 @@ rustPlatform.buildRustPackage rec {
     libadwaita
     librclone
     pango
+  ] ++ lib.optionals stdenv.isDarwin [
+    Security
+    Foundation
   ];
 
   preFixup = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f800aaa51d77..7209da7d1fbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29990,7 +29990,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Carbon;
   };
 
-  celeste = callPackage ../applications/networking/sync/celeste { };
+  celeste = callPackage ../applications/networking/sync/celeste {
+    inherit (darwin.apple_sdk.frameworks) Security Foundation;
+  };
 
   cyan = callPackage ../applications/graphics/cyan { };
 
