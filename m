From: "Jeff Spiers" <jeff@cusk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] joplin-desktop: use undmg instead of _7zz to unpack the .dmg archive
Date: Wed, 04 Dec 2024 23:45:09 +0000
Message-ID: <361912.patch.554b59d972b1@nixpkgs.nixlore.dev>
In-Reply-To: <361912@nixpkgs.nixlore.dev>
References: <361912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361912/commits/554b59d972b180c7e7f89f96427a2c95d4ea20e1
X-GitHub-Login: jspiers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 557be27e277c..92165c51c7e0 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, appimageTools, fetchurl, makeWrapper, _7zz }:
+{ lib, stdenv, appimageTools, fetchurl, makeWrapper, undmg }:
 
 let
   pname = "joplin-desktop";
@@ -64,7 +64,7 @@ let
   darwin = stdenv.mkDerivation {
     inherit pname version src meta;
 
-    nativeBuildInputs = [ _7zz ];
+    nativeBuildInputs = [ undmg ];
 
     sourceRoot = "Joplin.app";
 
