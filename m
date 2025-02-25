From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cosmic-launcher: refactor
Date: Tue, 25 Feb 2025 22:42:48 +0000
Message-ID: <385113.patch.c10374349f74@nixpkgs.nixlore.dev>
In-Reply-To: <385113@nixpkgs.nixlore.dev>
References: <385113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385113/commits/c10374349f74ec61c894b18aaec69e1301c8cb48
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-launcher/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-launcher/package.nix b/pkgs/by-name/co/cosmic-launcher/package.nix
index b3ded86538ac..34532464d590 100644
--- a/pkgs/by-name/co/cosmic-launcher/package.nix
+++ b/pkgs/by-name/co/cosmic-launcher/package.nix
@@ -8,9 +8,6 @@
   makeBinaryWrapper,
   libxkbcommon,
   wayland,
-  appstream-glib,
-  desktop-file-utils,
-  intltool,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -20,7 +17,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-launcher";
-    rev = "epoch-${version}";
+    tag = "epoch-${version}";
     hash = "sha256-0htDjdS8431orzNnetK0ubNvjO/5748YYqeESJKTUUs=";
   };
 
@@ -32,15 +29,14 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     makeBinaryWrapper
   ];
+
   buildInputs = [
     libxkbcommon
     wayland
-    appstream-glib
-    desktop-file-utils
-    intltool
   ];
 
   dontUseJustBuild = true;
+  dontUseJustCheck = true;
 
   justFlags = [
     "--set"
@@ -60,14 +56,14 @@ rustPlatform.buildRustPackage rec {
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
   '';
 
-  RUSTFLAGS = "--cfg tokio_unstable";
+  env."CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_RUSTFLAGS" = "--cfg tokio_unstable";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/pop-os/cosmic-launcher";
     description = "Launcher for the COSMIC Desktop Environment";
     mainProgram = "cosmic-launcher";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ nyabinary ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nyabinary ];
+    platforms = lib.platforms.linux;
   };
 }
