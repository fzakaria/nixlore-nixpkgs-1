From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dim: fix build
Date: Thu, 10 Apr 2025 02:41:34 +0000
Message-ID: <397565.patch.43b37983cf38@nixpkgs.nixlore.dev>
In-Reply-To: <397565@nixpkgs.nixlore.dev>
References: <397565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397565/commits/43b37983cf38ae7e4d1f3cb3e99ee91d2d7efcf1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dim/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/di/dim/package.nix b/pkgs/by-name/di/dim/package.nix
index 53ab3a0ed685..9369e055d850 100644
--- a/pkgs/by-name/di/dim/package.nix
+++ b/pkgs/by-name/di/dim/package.nix
@@ -14,9 +14,11 @@
   libva,
   fetchpatch,
 }:
-rustPlatform.buildRustPackage rec {
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dim";
   version = "0-unstable-2023-12-29";
+
   src = fetchFromGitHub {
     owner = "Dusk-Labs";
     repo = "dim";
@@ -26,8 +28,8 @@ rustPlatform.buildRustPackage rec {
 
   frontend = buildNpmPackage {
     pname = "dim-ui";
-    inherit version;
-    src = "${src}/ui";
+    inherit (finalAttrs) version;
+    src = "${finalAttrs.src}/ui";
 
     postPatch = ''
       ln -s ${./package-lock.json} package-lock.json
@@ -37,7 +39,9 @@ rustPlatform.buildRustPackage rec {
 
     installPhase = ''
       runHook preInstall
+
       cp -r build $out
+
       runHook postInstall
     '';
   };
@@ -62,6 +66,12 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postPatch = ''
+    substituteInPlace dim-core/src/lib.rs \
+      --replace-fail "#![deny(warnings)]" "#![warn(warnings)]"
+    substituteInPlace dim-events/src/lib.rs \
+      --replace-fail "#![deny(warnings)]" "#![warn(warnings)]"
+    substituteInPlace dim-database/src/lib.rs \
+      --replace-fail "#![deny(warnings)]" "#![warn(warnings)]"
     ln -sf ${./Cargo.lock} Cargo.lock
   '';
 
@@ -120,4 +130,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = [ lib.maintainers.misterio77 ];
     platforms = lib.platforms.unix;
   };
-}
+})
