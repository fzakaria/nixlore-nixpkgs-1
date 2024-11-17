From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lact: 0.5.6 -> 0.6.0
Date: Sun, 17 Nov 2024 03:07:50 +0000
Message-ID: <356625.patch.4248ace0609b@nixpkgs.nixlore.dev>
In-Reply-To: <356625@nixpkgs.nixlore.dev>
References: <356625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356625/commits/4248ace0609ba2aed84fba30742368ec8a736692
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index ed6a4db40ffa..9118e4c79906 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -14,16 +14,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lact";
-  version = "0.5.6";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "ilya-zlobintsev";
     repo = "LACT";
     rev = "v${version}";
-    hash = "sha256-iz6Pl+A7Y/Ljot3QH2GaopgtfuYLpTLSq6uSprQ2EEU=";
+    hash = "sha256-goNwLtVjNY3O/BhFrCcM3X11dtM34XgfHL6bh+YFoIY=";
   };
 
-  cargoHash = "sha256-uoMkz+0Jr07GpMRUKuJvrTTSAGdhLf35q/8but1fwIk=";
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-rgpBmoGCNMU5nFVxzNtqsPaOn93mHW5P2isKgbP9UN4=";
 
   nativeBuildInputs = [
     blueprint-compiler
@@ -40,7 +41,7 @@ rustPlatform.buildRustPackage rec {
 
   checkFlags = [
     # tries and fails to initialize gtk
-    "--skip=app::root_stack::thermals_page::fan_curve_frame::tests::set_get_curve"
+    "--skip=app::pages::thermals_page::fan_curve_frame::tests::set_get_curve"
   ];
 
   postPatch = ''
@@ -52,13 +53,6 @@ rustPlatform.buildRustPackage rec {
 
     substituteInPlace res/io.github.lact-linux.desktop \
       --replace Exec={lact,$out/bin/lact}
-
-    pushd $cargoDepsCopy/pciid-parser
-    oldHash=$(sha256sum src/lib.rs | cut -d " " -f 1)
-    substituteInPlace src/lib.rs --subst-var-by hwdata ${hwdata}
-    substituteInPlace .cargo-checksum.json \
-      --replace $oldHash $(sha256sum src/lib.rs | cut -d " " -f 1)
-    popd
   '';
 
   postInstall = ''
