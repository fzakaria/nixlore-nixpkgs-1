From: "vaw" <vaw@nlih.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iamb: Install additional files
Date: Mon, 26 May 2025 13:35:50 +0000
Message-ID: <411113.patch.ee8175da2a7a@nixpkgs.nixlore.dev>
In-Reply-To: <411113@nixpkgs.nixlore.dev>
References: <411113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411113/commits/ee8175da2a7a7fd00b52e66981f9829bbf36764b
X-GitHub-Login: VAWVAW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iamb/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ia/iamb/package.nix b/pkgs/by-name/ia/iamb/package.nix
index 0d4d13a18788..9357ce57fa4b 100644
--- a/pkgs/by-name/ia/iamb/package.nix
+++ b/pkgs/by-name/ia/iamb/package.nix
@@ -41,8 +41,10 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
-    OUT_DIR=$releaseDir/build/iamb-*/out
-    installManPage $OUT_DIR/iamb.{1,5}
+    installManPage $src/docs/iamb.{1,5}
+    install -D $src/docs/iamb.svg -t $out/share/icons/hicolor/scalable/apps
+    install -D $src/docs/iamb.metainfo.xml $out/share/appdata/chat.iamb.iamb.appdata.xml
+    install -D $src/iamb.desktop -t $out/share/applications
   '';
 
   nativeInstallCheckInputs = [
