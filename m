From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php8{1-4}Extensions.spx: 0.4.18 -> 0.4.20
Date: Sun, 13 Jul 2025 17:09:37 +0000
Message-ID: <424860.patch.0b5d0cd3487f@nixpkgs.nixlore.dev>
In-Reply-To: <424860@nixpkgs.nixlore.dev>
References: <424860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424860/commits/0b5d0cd3487fa5beaa62646426144a82f62d631f
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/spx/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/php-packages/spx/default.nix b/pkgs/development/php-packages/spx/default.nix
index 7b9e73b538de..b56996b944f7 100644
--- a/pkgs/development/php-packages/spx/default.nix
+++ b/pkgs/development/php-packages/spx/default.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "0.4.18";
+  version = "0.4.20";
 in
 buildPecl {
   inherit version;
@@ -16,15 +16,13 @@ buildPecl {
     owner = "NoiseByNorthwest";
     repo = "php-spx";
     rev = "v${version}";
-    hash = "sha256-Dcv8ncYPIug7e24mvL1gn0x0CeLNAck8djm/r/yiPe8=";
+    hash = "sha256-2MOl9waWY3zK5NzQ19TJKK8kE7xC4K+e9AwV+wyAHZc=";
   };
 
-  configureFlags = [ "--with-zlib-dir=${zlib.dev}" ];
-
-  preConfigure = ''
-    substituteInPlace Makefile.frag \
-      --replace '$(INSTALL_ROOT)$(prefix)/share/misc/php-spx/assets/web-ui' '${placeholder "out"}/share/misc/php-spx/assets/web-ui'
-  '';
+  configureFlags = [
+    "--with-zlib-dir=${zlib.dev}"
+    "--with-spx-assets-dir=${placeholder "out"}/share/misc/php-spx/assets/"
+  ];
 
   meta = {
     changelog = "https://github.com/NoiseByNorthwest/php-spx/releases/tag/${version}";
