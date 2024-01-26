From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yazi: add desktop entry and logo
Date: Fri, 26 Jan 2024 07:47:25 +0000
Message-ID: <283945.patch.622a47d1bb20@nixpkgs.nixlore.dev>
In-Reply-To: <283945@nixpkgs.nixlore.dev>
References: <283945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283945/commits/622a47d1bb200fa3fe60e9683934d2f7a2db92dc
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/yazi/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/file-managers/yazi/default.nix b/pkgs/applications/file-managers/yazi/default.nix
index b559f8886572..f890eb3140ab 100644
--- a/pkgs/applications/file-managers/yazi/default.nix
+++ b/pkgs/applications/file-managers/yazi/default.nix
@@ -4,6 +4,7 @@
 
 , makeWrapper
 , installShellFiles
+, imagemagick
 , stdenv
 , Foundation
 
@@ -44,7 +45,7 @@ rustPlatform.buildRustPackage rec {
 
   env.YAZI_GEN_COMPLETIONS = true;
 
-  nativeBuildInputs = [ makeWrapper installShellFiles ];
+  nativeBuildInputs = [ makeWrapper installShellFiles imagemagick ];
   buildInputs = lib.optionals stdenv.isDarwin [ Foundation ];
 
   postInstall = with lib;
@@ -67,6 +68,15 @@ rustPlatform.buildRustPackage rec {
         --bash ./yazi-config/completions/yazi.bash \
         --fish ./yazi-config/completions/yazi.fish \
         --zsh  ./yazi-config/completions/_yazi
+
+      # Resize logo
+      for RES in 16 24 32 48 64 128 256; do
+        mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
+        convert assets/logo.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/yazi.png
+      done
+
+      mkdir -p $out/share/applications
+      install -m644 assets/yazi.desktop $out/share/applications/
     '';
 
   passthru.updateScript = nix-update-script { };
