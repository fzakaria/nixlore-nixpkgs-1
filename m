From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] jujutsu: update `cargoBuildFlags` comment
Date: Thu, 05 Sep 2024 03:25:16 +0000
Message-ID: <339702.patch.92d1f27b5328@nixpkgs.nixlore.dev>
In-Reply-To: <339702@nixpkgs.nixlore.dev>
References: <339702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339702/commits/92d1f27b5328c2b518562e0e5579147cd2507edc
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test executables are no longer installed by default, but this
still picks up one of the build tools.

Additionally, move the derivation attribute according to convention.
---
 pkgs/by-name/ju/jujutsu/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 210c3a1d5476..5069165eddfa 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -37,11 +37,6 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-BOO1jP1Y5CNbE97zj+tpariiBdcuxKb1wyvI7i/VpYI=";
 
-  cargoBuildFlags = [
-    "--bin"
-    "jj"
-  ]; # don't install the fake editors
-
   nativeBuildInputs = [
     installShellFiles
     pkg-config
@@ -66,6 +61,12 @@ rustPlatform.buildRustPackage {
     openssh
   ];
 
+  cargoBuildFlags = [
+    # Don’t install the `gen-protos` build tool.
+    "--bin"
+    "jj"
+  ];
+
   useNextest = true;
 
   cargoTestFlags = [
