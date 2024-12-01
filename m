From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php84Extensions.imagick: fix darwin build
Date: Sun, 01 Dec 2024 08:56:03 +0000
Message-ID: <360710.patch.f87e3eb79cb8@nixpkgs.nixlore.dev>
In-Reply-To: <360710@nixpkgs.nixlore.dev>
References: <360710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360710/commits/f87e3eb79cb830b6be73bed06093886cc2101837
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e826b78b0f977c2a61fe2a42c8632a141f706c5)
---
 pkgs/development/php-packages/imagick/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/php-packages/imagick/default.nix b/pkgs/development/php-packages/imagick/default.nix
index d8570ee24ba8..a9270a025dc6 100644
--- a/pkgs/development/php-packages/imagick/default.nix
+++ b/pkgs/development/php-packages/imagick/default.nix
@@ -1,9 +1,11 @@
 {
   buildPecl,
+  fetchpatch,
   lib,
   imagemagick,
   pkg-config,
   pcre2,
+  php,
 }:
 
 buildPecl {
@@ -16,6 +18,16 @@ buildPecl {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ pcre2 ];
 
+  patches = lib.optionals (lib.versionAtLeast php.version "8.4") [
+    # PHP 8.4 compatibility patch based on https://github.com/Imagick/imagick/pull/690
+    # These is also an alternative https://github.com/Imagick/imagick/pull/704
+    # Which includes more changes but doesn't apply cleanly.
+    (fetchpatch {
+      url = "https://github.com/Imagick/imagick/commit/65e27f2bc02e7e8f1bf64e26e359e42a1331fca1.patch";
+      hash = "sha256-I0FwdqtQ/Y/QVkCl+nWPBIxsdQY6qcjdwiA/BaLNl7g=";
+    })
+  ];
+
   meta = with lib; {
     description = "Imagick is a native php extension to create and modify images using the ImageMagick API";
     license = licenses.php301;
