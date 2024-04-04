From: "colbs255" <colby@dev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yazi: icons and desktop entry
Date: Thu, 04 Apr 2024 02:12:13 +0000
Message-ID: <301413.patch.9a6883d78212@nixpkgs.nixlore.dev>
In-Reply-To: <301413@nixpkgs.nixlore.dev>
References: <301413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301413/commits/9a6883d78212976ad5fed73f496ff274843e4132
X-GitHub-Login: colbs255
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi-unwrapped/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
index 275f2cdf888a..165fa9653319 100644
--- a/pkgs/by-name/ya/yazi-unwrapped/package.nix
+++ b/pkgs/by-name/ya/yazi-unwrapped/package.nix
@@ -7,6 +7,7 @@
 , Foundation
 
 , nix-update-script
+, imagemagick
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -24,7 +25,7 @@ rustPlatform.buildRustPackage rec {
 
   env.YAZI_GEN_COMPLETIONS = true;
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [ installShellFiles imagemagick ];
   buildInputs = lib.optionals stdenv.isDarwin [ Foundation ];
 
   postInstall = ''
@@ -32,6 +33,15 @@ rustPlatform.buildRustPackage rec {
       --bash ./yazi-boot/completions/yazi.bash \
       --fish ./yazi-boot/completions/yazi.fish \
       --zsh  ./yazi-boot/completions/_yazi
+
+    # Resize logo
+    for RES in 16 24 32 48 64 128 256; do
+      mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
+      convert assets/logo.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/yazi.png
+    done
+
+    mkdir -p $out/share/applications
+    install -m644 assets/yazi.desktop $out/share/applications/
   '';
 
   passthru.updateScript = nix-update-script { };
