From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use dontCargo{Build,Check,Install}
Date: Wed, 06 Nov 2024 13:45:26 +0000
Message-ID: <354024.patch.05ac36fa30a3@nixpkgs.nixlore.dev>
In-Reply-To: <354024@nixpkgs.nixlore.dev>
References: <354024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354024/commits/05ac36fa30a32157099f9828132ba20f665b6424
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are a better way to do the same thing.  They didn't exist when I
needed to do this in the zcash derivation, and then I didn't realise
they'd started existing when I did the same in cosmic-comp.
---
 pkgs/applications/blockchains/zcash/default.nix | 6 +++---
 pkgs/by-name/co/cosmic-comp/package.nix         | 3 +--
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
index 35a3bdb91e8a..f2c3cc7a065f 100644
--- a/pkgs/applications/blockchains/zcash/default.nix
+++ b/pkgs/applications/blockchains/zcash/default.nix
@@ -39,9 +39,9 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
   # Use the stdenv default phases (./configure; make) instead of the
   # ones from buildRustPackage.
   configurePhase = "configurePhase";
-  buildPhase = "buildPhase";
-  checkPhase = "checkPhase";
-  installPhase = "installPhase";
+  dontCargoBuild = true;
+  dontCargoCheck = true;
+  dontCargoInstall = true;
 
   postPatch = ''
     # Have to do this here instead of in preConfigure because
diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
index 09e457dc8557..d90047e3be51 100644
--- a/pkgs/by-name/co/cosmic-comp/package.nix
+++ b/pkgs/by-name/co/cosmic-comp/package.nix
@@ -83,8 +83,7 @@ rustPlatform.buildRustPackage rec {
     "CARGO_TARGET_DIR=target/${stdenv.hostPlatform.rust.cargoShortTarget}"
   ];
 
-  # Use default stdenv installPhase, not the buildRustPackage one.
-  installPhase = "installPhase";
+  dontCargoInstall = true;
 
   # These libraries are only used by the X11 backend, which will not
   # be the common case, so just make them available, don't link them.
