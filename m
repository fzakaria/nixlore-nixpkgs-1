From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages.plugins.civicrm: bump civicrm to 6.2.0 and fix install
Date: Sat, 24 May 2025 11:03:03 +0000
Message-ID: <410483.patch.8b06db0131f3@nixpkgs.nixlore.dev>
In-Reply-To: <410483@nixpkgs.nixlore.dev>
References: <410483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410483/commits/8b06db0131f34860685fefe8791f0ff28e360d7b
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/wordpress/packages/thirdparty.nix        | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/thirdparty.nix b/pkgs/servers/web-apps/wordpress/packages/thirdparty.nix
index 535e57b526ca..62b2cf19103a 100644
--- a/pkgs/servers/web-apps/wordpress/packages/thirdparty.nix
+++ b/pkgs/servers/web-apps/wordpress/packages/thirdparty.nix
@@ -6,13 +6,18 @@
 {
   plugins.civicrm = stdenv.mkDerivation rec {
     pname = "civicrm";
-    version = "5.56.0";
+    version = "6.2.0";
     src = fetchzip {
       inherit version;
       name = pname;
-      url = "https://storage.googleapis.com/${pname}/${pname}-stable/${version}/${pname}-${version}-wordpress.zip";
-      hash = "sha256-XsNFxVL0LF+OHlsqjjTV41x9ERLwMDq9BnKKP3Px2aI=";
+      url = "https://download.civicrm.org/${pname}-${version}-wordpress.zip";
+      hash = "sha256-Bx1rixRbqJsiMrIIkzTGeqLIc5raiNoUVTsoxZ6q9uU=";
     };
+    installPhase = ''
+      runHook preInstall
+      cp -r ./ -T $out
+      runHook postInstall
+    '';
     meta.license = lib.licenses.agpl3Only;
   };
   themes = {
