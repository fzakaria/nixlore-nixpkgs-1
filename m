From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veloren: 0.16.0 -> 0.17.0
Date: Sat, 28 Dec 2024 23:04:57 +0000
Message-ID: <368944.patch.8abae50025b5@nixpkgs.nixlore.dev>
In-Reply-To: <368944@nixpkgs.nixlore.dev>
References: <368944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368944/commits/8abae50025b55a4ed073999af28e00e5bbc02501
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/veloren/veloren/-/compare/v0.16.0...v0.17.0

Changelog:
https://gitlab.com/veloren/veloren/-/blob/v0.17.0/CHANGELOG.md?ref_type=tags
---
 pkgs/by-name/ve/veloren/fix-assets-path.patch |  8 +--
 pkgs/by-name/ve/veloren/package.nix           | 59 +++++++++++--------
 2 files changed, 36 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/ve/veloren/fix-assets-path.patch b/pkgs/by-name/ve/veloren/fix-assets-path.patch
index 8973c74b8cd4..c642b2027b1f 100644
--- a/pkgs/by-name/ve/veloren/fix-assets-path.patch
+++ b/pkgs/by-name/ve/veloren/fix-assets-path.patch
@@ -1,11 +1,5 @@
-commit 3048885aa749774b5677ab8df8f1a3eeff125d7a
-Author: rnhmjoj <rnhmjoj@inventati.org>
-Date:   Tue Aug 6 08:36:38 2024 +0200
-
-    Fix assets path on NixOS
-
 diff --git a/common/assets/src/lib.rs b/common/assets/src/lib.rs
-index 03746dc4..c69d607b 100644
+index 03746dc45..c69d607b0 100644
 --- a/common/assets/src/lib.rs
 +++ b/common/assets/src/lib.rs
 @@ -400,6 +400,13 @@ lazy_static! {
diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
index 6af10dc7ac16..b332442c780e 100644
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -11,32 +11,41 @@
   libxkbcommon,
 }:
 
-let
-  # Note: use this to get the release metadata
-  # https://gitlab.com/api/v4/projects/10174980/repository/tags/v{version}
-  version = "0.16.0";
-  date = "2023-03-30-03:28";
-  rev = "80fe5ca64b40fbf3e0e393a44f8880a79a6a5380";
-in
-
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "veloren";
-  inherit version;
+  version = "0.17.0";
 
   src = fetchFromGitLab {
     owner = "veloren";
     repo = "veloren";
-    inherit rev;
-    hash = "sha256-h2hLO227aeK2oEFfdGMgmtMkA9cn9AgQ9w6myb+8W8c=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AnmXn4GWzxu27FUyQIIVnANtu3sr0NIi7seN7buAtL8=";
   };
 
+  # cargoLock.lockFile = ./Cargo.lock;
+  # cargoLock.outputHashes = {
+  #   # Hashes of dependencies pinned to a git commit
+  #   "auth-common-0.1.0" = "sha256-6tUutHLY309xSBT2D7YueAmsAWyVn410XNKFT8yuTgA=";
+  #   "conrod_core-0.63.0" = "sha256-GxakbJBVTFgbtUsa2QB105xgd+aULuWLBlv719MIzQY=";
+  #   "egui_wgpu_backend-0.26.0" = "sha256-47XZoE7bFRv/TG4EmM2qit5L21qsKT6Nt/t1y/NMneQ=";
+  #   "fluent-0.16.0" = "sha256-xN+DwObqoToqprLDy3yvTiqclIIOsuUtpAQ6W1mdf0I=";
+  #   "iced_core-0.4.0" = "sha256-5s6IXcitoGcHS0FUx/cujx9KLBpaUuMnugmBged1cLA=";
+  #   "keyboard-keynames-0.1.2" = "sha256-5I70zT+Lwt0JXJgTAy/VygHdxIBuE/u3pq8LP8NkRdE=";
+  #   "naga-0.14.2" = "sha256-yyLrJNhbu/RIVr0hM7D7Rwd7vH3xX8Dns+u6m8NEU2M=";
+  #   "portpicker-0.1.0" = "sha256-or1907XdrDIyFzHNmW6me2EIyEQ8sjVIowfGsypa4jU=";
+  #   "shaderc-0.8.0" = "sha256-BU736g075i3GqlyyB9oyoVlQqNcWbZEGa8cdge1aMq0=";
+  #   "specs-0.20.0" = "sha256-OHnlag6SJ1rlAYnlmVD+uqY+kFNsbQ42W21RrEa8Xn0=";
+  # };
   cargoPatches = [
-    ./fix-on-rust-stable.patch
+    # ./fix-on-rust-stable.patch
     ./fix-assets-path.patch
   ];
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-3XHuAgue0Id1oxCJ8NLZ4wYjMfND+C1iIW+AnMKXd54=";
+  cargoHash = "sha256-oUoLKxdAI149e97Kgc1lOKj5UwI97hzmcESXlvllGyg=";
+
+  # Use our Cargo.lock
+  # cp ${./Cargo.lock} Cargo.lock
 
   postPatch = ''
     # Force vek to build in unstable mode
@@ -64,8 +73,9 @@ rustPlatform.buildRustPackage {
     RUSTC_BOOTSTRAP = true;
 
     # Set version info, required by veloren-common
-    NIX_GIT_TAG = "v${version}";
-    NIX_GIT_HASH = "${lib.substring 0 7 rev}/${date}";
+    NIX_GIT_TAG = "v${finalAttrs.version}";
+    NIX_GIT_HASH = "00000000";
+    # NIX_GIT_HASH = "${lib.substring 0 7 rev}/${date}";
 
     # Save game data under user's home directory,
     # otherwise it defaults to $out/bin/../userdata
@@ -94,21 +104,22 @@ rustPlatform.buildRustPackage {
   postInstall = ''
     # Icons
     install -Dm644 assets/voxygen/net.veloren.veloren.desktop -t "$out/share/applications"
-    install -Dm644 assets/voxygen/net.veloren.veloren.png "$out/share/pixmaps"
-    install -Dm644 assets/voxygen/net.veloren.veloren.metainfo.xml "$out/share/metainfo"
+    install -Dm644 assets/voxygen/net.veloren.veloren.metainfo.xml -t "$out/share/metainfo"
+    install -Dm644 assets/voxygen/net.veloren.veloren.png -t "$out/share/pixmaps"
     # Assets directory
     mkdir -p "$out/share/veloren"; cp -ar assets "$out/share/veloren/"
   '';
 
-  meta = with lib; {
-    description = "An open world, open source voxel RPG";
+  meta = {
+    description = "Open world, open source voxel RPG";
     homepage = "https://www.veloren.net";
-    license = licenses.gpl3;
+    changelog = "https://gitlab.com/veloren/veloren/-/blob/v${finalAttrs.version}/CHANGELOG.md?ref_type=tags";
+    license = lib.licenses.gpl3;
     mainProgram = "veloren-voxygen";
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       rnhmjoj
       tomodachi94
     ];
   };
-}
+})
