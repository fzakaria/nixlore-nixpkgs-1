From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obs-studio-plugins.obs-scale-to-sound: refactor
Date: Sat, 22 Feb 2025 15:08:31 +0000
Message-ID: <384265.patch.07eeb1f1a2db@nixpkgs.nixlore.dev>
In-Reply-To: <384265@nixpkgs.nixlore.dev>
References: <384265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384265/commits/07eeb1f1a2db1b0253faab1925a806c86ecc3d64
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-scale-to-sound.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
index 3b3f9c6e8220..20480b59c210 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
@@ -13,11 +13,12 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "dimtpap";
     repo = "obs-scale-to-sound";
-    rev = version;
-    sha256 = "sha256-q/zNHPazNwmd7GHXrxNgajtOhcW+oTgH9rkIBzJpdpA=";
+    tag = version;
+    hash = "sha256-q/zNHPazNwmd7GHXrxNgajtOhcW+oTgH9rkIBzJpdpA=";
   };
 
   nativeBuildInputs = [ cmake ];
+
   buildInputs = [ obs-studio ];
 
   cmakeFlags = [
@@ -25,17 +26,17 @@ stdenv.mkDerivation rec {
   ];
 
   postInstall = ''
-    mkdir $out/lib $out/share
+    mkdir -p $out/lib $out/share
     mv $out/obs-plugins/64bit $out/lib/obs-plugins
     rm -rf $out/obs-plugins
     mv $out/data $out/share/obs
   '';
 
-  meta = with lib; {
+  meta = {
     description = "OBS filter plugin that scales a source reactively to sound levels";
     homepage = "https://github.com/dimtpap/obs-scale-to-sound";
-    maintainers = with maintainers; [ flexiondotorg ];
-    license = licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ flexiondotorg ];
+    license = lib.licenses.gpl2Plus;
     platforms = [
       "x86_64-linux"
       "i686-linux"
