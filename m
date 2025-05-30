From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] smtp4dev: use finalAttrs pattern
Date: Fri, 30 May 2025 05:22:38 +0000
Message-ID: <412250.patch.68288c643aed@nixpkgs.nixlore.dev>
In-Reply-To: <412250@nixpkgs.nixlore.dev>
References: <412250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412250/commits/68288c643aedc2272e4d654cce1b8b978363bd36
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7149b4252d9cab18118b6c6dde10785562985384)
---
 pkgs/by-name/sm/smtp4dev/package.nix | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
index 6b646d67af72..8d397f268941 100644
--- a/pkgs/by-name/sm/smtp4dev/package.nix
+++ b/pkgs/by-name/sm/smtp4dev/package.nix
@@ -9,25 +9,19 @@
   dotnetCorePackages,
   nix-update-script,
 }:
-let
+
+buildDotnetModule (finalAttrs: {
+  pname = "smtp4dev";
   version = "3.8.6";
+
   src = fetchFromGitHub {
     owner = "rnwood";
     repo = "smtp4dev";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-k4nerh4cVVcFQF7a4Wvcfhefa3SstEOASk+0soN0n9k=";
   };
-  npmRoot = "Rnwood.Smtp4dev/ClientApp";
+
   patches = [ ./smtp4dev-npm-packages.patch ];
-in
-buildDotnetModule {
-  inherit
-    version
-    src
-    npmRoot
-    patches
-    ;
-  pname = "smtp4dev";
 
   nativeBuildInputs = [
     nodejs
@@ -36,10 +30,12 @@ buildDotnetModule {
     stdenv.cc # c compiler is needed for compiling npm-deps
   ];
 
+  npmRoot = "Rnwood.Smtp4dev/ClientApp";
+
   npmDeps = fetchNpmDeps {
-    inherit src patches;
+    inherit (finalAttrs) src patches;
     hash = "sha256-Uj0EnnsA+QHq5KHF2B93OG8rwxYrV6sEgMTbd43ttCA=";
-    postPatch = "cd ${npmRoot}";
+    postPatch = "cd ${finalAttrs.npmRoot}";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
@@ -67,4 +63,4 @@ buildDotnetModule {
     ];
     platforms = lib.platforms.unix;
   };
-}
+})
