From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdio: include all official mirrors
Date: Sun, 06 Apr 2025 08:21:20 +0000
Message-ID: <396510.patch.df418dd32f45@nixpkgs.nixlore.dev>
In-Reply-To: <396510@nixpkgs.nixlore.dev>
References: <396510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396510/commits/df418dd32f45305e781ef532347ce5cbfb58f908
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a GNU project also hosted on GNU Savannah, its other mirror should be
supported. This is also better for server downtime not having a single
point a failure — something we should all embrace.
---
 pkgs/by-name/li/libcdio/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
index 73f1f6de7667..717aa88173a3 100644
--- a/pkgs/by-name/li/libcdio/package.nix
+++ b/pkgs/by-name/li/libcdio/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchzip,
   nix-update-script,
   autoreconfHook,
   testers,
@@ -17,10 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libcdio";
   version = "2.2.0";
 
-  src = fetchFromGitHub {
-    owner = "libcdio";
-    repo = "libcdio";
-    tag = finalAttrs.version;
+  src = fetchzip {
+    urls = [
+      "https://github.com/libcdio/libcdio/archive/refs/tags/${finalAttrs.version}.tar.gz"
+      "https://git.savannah.gnu.org/cgit/libcdio.git/snapshot/libcdio-${finalAttrs.version}.tar.gz"
+    ];
     hash = "sha256-izjZk2kz9PkLm9+INUdl1e7jMz3nUsQKdplKI9Io+CM=";
   };
 
