From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rnnoise-plugin: split outputs
Date: Thu, 15 May 2025 11:57:54 +0000
Message-ID: <407334.patch.de7174dc7442@nixpkgs.nixlore.dev>
In-Reply-To: <407334@nixpkgs.nixlore.dev>
References: <407334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407334/commits/de7174dc744236d617b762fbabc459486b065583
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnnoise-plugin/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/rn/rnnoise-plugin/package.nix b/pkgs/by-name/rn/rnnoise-plugin/package.nix
index af7cf9108cac..ffb0c4683f66 100644
--- a/pkgs/by-name/rn/rnnoise-plugin/package.nix
+++ b/pkgs/by-name/rn/rnnoise-plugin/package.nix
@@ -13,6 +13,7 @@
 stdenv.mkDerivation rec {
   pname = "rnnoise-plugin";
   version = "1.10";
+  outputs = [ "out" "ladspa" "lv2" "lxvst" "vst3" ];
 
   src = fetchFromGitHub {
     owner = "werman";
@@ -43,6 +44,15 @@ stdenv.mkDerivation rec {
       webkitgtk_4_0
     ];
 
+  # Move each plugin into a dedicated output, leaving a symlink in $out for backwards compatibility
+  postInstall = ''
+    for plugin in ladspa lv2 lxvst vst3; do
+      mkdir -p ''${!plugin}/lib
+      mv $out/lib/$plugin ''${!plugin}/lib/$plugin
+      ln -s ''${!plugin}/lib/$plugin $out/lib/$plugin
+    done
+  '';
+
   meta = with lib; {
     description = "Real-time noise suppression plugin for voice based on Xiph's RNNoise";
     homepage = "https://github.com/werman/noise-suppression-for-voice";
