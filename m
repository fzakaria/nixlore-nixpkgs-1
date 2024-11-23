From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poppler: fix strictDeps
Date: Sat, 23 Nov 2024 16:32:46 +0000
Message-ID: <358488.patch.d73f7cf0f3ea@nixpkgs.nixlore.dev>
In-Reply-To: <358488@nixpkgs.nixlore.dev>
References: <358488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358488/commits/d73f7cf0f3ead12392792e1c8633f4318533e37a
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: https://github.com/NixOS/nixpkgs/issues/178468
---
 pkgs/development/libraries/poppler/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 368c5a06a463..b56e529113d1 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -9,6 +9,7 @@
 , curl
 , fontconfig
 , freetype
+, glib
 , lcms
 , libiconv
 , libintl
@@ -76,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     ninja
     pkg-config
     python3
+    glib # for glib-mkenums
   ];
 
   buildInputs = [
