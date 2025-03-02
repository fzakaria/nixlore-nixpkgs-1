From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vice: 3.8 -> 3.9
Date: Sun, 02 Mar 2025 17:56:12 +0000
Message-ID: <386439.patch.2a51c0cf2599@nixpkgs.nixlore.dev>
In-Reply-To: <386439@nixpkgs.nixlore.dev>
References: <386439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386439/commits/2a51c0cf2599457b4461c5da3965ae168849cc9b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vice/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vice/package.nix b/pkgs/by-name/vi/vice/package.nix
index 349bc4cb798b..9321531ae43b 100644
--- a/pkgs/by-name/vi/vice/package.nix
+++ b/pkgs/by-name/vi/vice/package.nix
@@ -23,15 +23,16 @@
   file,
   wrapGAppsHook3,
   xdg-utils,
+  libevdev,
 }:
 
 stdenv.mkDerivation rec {
   pname = "vice";
-  version = "3.8";
+  version = "3.9";
 
   src = fetchurl {
     url = "mirror://sourceforge/vice-emu/vice-${version}.tar.gz";
-    sha256 = "sha256-HX3E0PK7zCqHG7lU/0pd9jBI3qnBb18em8gmD6QaEAQ=";
+    sha256 = "sha256-QCArY0VeJrh+zGPrWlIyLG+j9XyrEqzwwifPn02uw3A=";
   };
 
   nativeBuildInputs = [
@@ -58,6 +59,7 @@ stdenv.mkDerivation rec {
     SDL_image
     xa
     xdg-utils
+    libevdev
   ];
   dontDisableStatic = true;
   configureFlags = [
