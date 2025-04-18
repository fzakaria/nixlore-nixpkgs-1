From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] t-rec: moderinize
Date: Fri, 18 Apr 2025 04:29:56 +0000
Message-ID: <399645.patch.f553f295e377@nixpkgs.nixlore.dev>
In-Reply-To: <399645@nixpkgs.nixlore.dev>
References: <399645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399645/commits/f553f295e37751ef24450cf1c5801912a3d235b4
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/t-rec/default.nix     | 43 ++++++++++++++++++---------------
 pkgs/top-level/all-packages.nix |  4 +--
 2 files changed, 24 insertions(+), 23 deletions(-)

diff --git a/pkgs/misc/t-rec/default.nix b/pkgs/misc/t-rec/default.nix
index 5e8ff5be7ed1..b9b13483c7f5 100644
--- a/pkgs/misc/t-rec/default.nix
+++ b/pkgs/misc/t-rec/default.nix
@@ -1,55 +1,58 @@
 {
   lib,
   stdenv,
-  imagemagick,
-  ffmpeg,
   rustPlatform,
   fetchFromGitHub,
   makeWrapper,
+  imagemagick,
   libiconv,
-  Foundation,
+  ffmpeg,
+  versionCheckHook,
+  nix-update-script,
 }:
-
-let
-  binPath = lib.makeBinPath [
-    imagemagick
-    ffmpeg
-  ];
-in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "t-rec";
   version = "0.7.9";
 
   src = fetchFromGitHub {
     owner = "sassman";
     repo = "t-rec-rs";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-aQX+JJ2MwzzxJkA1vsE8JqvYpWtqyycvycPc2pyFU7g=";
   };
 
+  cargoHash = "sha256-AgSYM2a9XGH2X4dcp5CSMnt0Bq/5XT8C3g1R2UX4mLY=";
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs =
     [ imagemagick ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       libiconv
-      Foundation
     ];
 
   postInstall = ''
-    wrapProgram "$out/bin/t-rec" --prefix PATH : "${binPath}"
+    wrapProgram "$out/bin/t-rec" --prefix PATH : "${
+      lib.makeBinPath [
+        imagemagick
+        ffmpeg
+      ]
+    }"
   '';
 
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-AgSYM2a9XGH2X4dcp5CSMnt0Bq/5XT8C3g1R2UX4mLY=";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Blazingly fast terminal recorder that generates animated gif images for the web written in rust";
     homepage = "https://github.com/sassman/t-rec-rs";
-    license = with licenses; [ gpl3Only ];
-    maintainers = with maintainers; [
+    changelog = "https://github.com/sassman/t-rec-rs/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [
       hoverbear
       matthiasbeyer
     ];
     mainProgram = "t-rec";
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff9041c61f98..74462d6bb175 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16411,9 +16411,7 @@ with pkgs;
 
   tests-stdenv-gcc-stageCompare = callPackage ../test/stdenv/gcc-stageCompare.nix { };
 
-  t-rec = callPackage ../misc/t-rec {
-    inherit (darwin.apple_sdk.frameworks) Foundation;
-  };
+  t-rec = callPackage ../misc/t-rec { };
 
   twinkle = qt5.callPackage ../applications/networking/instant-messengers/twinkle { };
 
