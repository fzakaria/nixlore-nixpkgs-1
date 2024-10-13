From: "Melody Renata" <me@lovingmelody.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update lug-helper: 2.18 -> 3.0.1
Date: Sun, 13 Oct 2024 04:28:10 +0000
Message-ID: <348191.patch.07037eea3625@nixpkgs.nixlore.dev>
In-Reply-To: <348191@nixpkgs.nixlore.dev>
References: <348191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348191/commits/07037eea3625577e9f241568b06196ee7b2419bf
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lug-helper/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lug-helper/package.nix b/pkgs/by-name/lu/lug-helper/package.nix
index 7f6324d8162e..d982f30a8989 100644
--- a/pkgs/by-name/lu/lug-helper/package.nix
+++ b/pkgs/by-name/lu/lug-helper/package.nix
@@ -12,12 +12,12 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   name = "lug-helper";
-  version = "2.18";
+  version = "3.0.1";
   src = fetchFromGitHub {
     owner = "starcitizen-lug";
     repo = "lug-helper";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-x6o9hNXadlZrww5+a9xZtNfRwxKuTO/O9M9iYvhMIYc=";
+    hash = "sha256-GL+pPyj3Qz+wmJD59kfGz80LufotPq2KdaLQCkQnCFg=";
   };
 
   buildInputs = [
@@ -45,7 +45,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   postInstall = ''
     install -Dm755 lug-helper.sh $out/bin/lug-helper
-    install -Dm644 lug-logo.png $out/share/pixmaps/lug-logo.png
+    install -Dm644 lug-logo.png $out/share/icons/hicolor/256x256/apps/lug-logo.png
+    install -Dm644 rsi-launcher.png $out/share/icons/hicolor/256x256/apps/rsi-launcher.png
     install -Dm644 lib/* -t $out/share/lug-helper
 
     wrapProgram $out/bin/lug-helper \
