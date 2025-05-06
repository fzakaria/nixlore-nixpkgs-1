From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-play: 1.6.3 -> 1.7.4
Date: Tue, 06 May 2025 03:25:27 +0000
Message-ID: <404544.patch.1349532a504f@nixpkgs.nixlore.dev>
In-Reply-To: <404544@nixpkgs.nixlore.dev>
References: <404544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404544/commits/1349532a504f03383f44b98d1b3a9485ead3f12b
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-play/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/go/google-play/package.nix b/pkgs/by-name/go/google-play/package.nix
index c404013adc2d..1077cb5bfda4 100644
--- a/pkgs/by-name/go/google-play/package.nix
+++ b/pkgs/by-name/go/google-play/package.nix
@@ -2,17 +2,18 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  nix-update-script,
 }:
 
 buildGoModule rec {
   pname = "google-play";
-  version = "1.6.3";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
-    owner = "3052";
-    repo = "google";
-    rev = "v${version}";
-    hash = "sha256-Wf7k76TXBr10FIclo/Ny8MLDDSNXu54JTDS0vfw4UXA=";
+    owner = "UlyssesZh";
+    repo = "google-play";
+    tag = "v${version}";
+    hash = "sha256-Qv79fM59AQ+Y0OfWXKW1Jub07J5net3pP8ANm7CtB6A=";
   };
 
   subPackages = [
@@ -20,14 +21,16 @@ buildGoModule rec {
     "internal/badging"
   ];
 
-  vendorHash = "sha256-NVN5qoGXiL6lOPZejUhK55EuzF7R0KsIT+2oCzK+Qg0=";
+  vendorHash = "sha256-+n08a22VEHjKUyk/XxTXBu9yYggSgIxCFx8PFtA2OCc=";
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "CLI app to download APK from Google Play or send API requests";
     maintainers = with lib.maintainers; [ ulysseszhan ];
     # https://polyformproject.org/licenses/noncommercial/1.0.0
     license = lib.licenses.unfree;
-    homepage = "https://github.com/3052/google";
+    homepage = "https://github.com/UlyssesZh/google-play";
     mainProgram = "play";
     platforms = lib.platforms.unix;
   };
