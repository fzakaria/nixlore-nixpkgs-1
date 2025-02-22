From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio-plugins.obs-scale-to-sound: 1.2.3 -> 1.2.4
Date: Sat, 22 Feb 2025 15:08:32 +0000
Message-ID: <384265.patch.989f44dd31ee@nixpkgs.nixlore.dev>
In-Reply-To: <384265@nixpkgs.nixlore.dev>
References: <384265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384265/commits/989f44dd31ee6e33e57847354e01233a5f306f55
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-scale-to-sound.nix   | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
index 20480b59c210..1c65bff9b0f1 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-scale-to-sound";
-  version = "1.2.3";
+  version = "1.2.4";
 
   src = fetchFromGitHub {
     owner = "dimtpap";
     repo = "obs-scale-to-sound";
     tag = version;
-    hash = "sha256-q/zNHPazNwmd7GHXrxNgajtOhcW+oTgH9rkIBzJpdpA=";
+    hash = "sha256-N6OMufx4+WyLGnIZQNxwlPdlmsa+GoZhuDMS9NIbIGE=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -25,13 +25,6 @@ stdenv.mkDerivation rec {
     "-DBUILD_OUT_OF_TREE=On"
   ];
 
-  postInstall = ''
-    mkdir -p $out/lib $out/share
-    mv $out/obs-plugins/64bit $out/lib/obs-plugins
-    rm -rf $out/obs-plugins
-    mv $out/data $out/share/obs
-  '';
-
   meta = {
     description = "OBS filter plugin that scales a source reactively to sound levels";
     homepage = "https://github.com/dimtpap/obs-scale-to-sound";
