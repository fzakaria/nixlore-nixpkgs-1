From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spice: 0.15.2 -> 0.16.0
Date: Mon, 19 May 2025 22:54:16 +0000
Message-ID: <408888.patch.d291fcc46e00@nixpkgs.nixlore.dev>
In-Reply-To: <408888@nixpkgs.nixlore.dev>
References: <408888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408888/commits/d291fcc46e00d7a588f6b64660cf0b4c799d199c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spice/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sp/spice/package.nix b/pkgs/by-name/sp/spice/package.nix
index 0d9c3f1b8450..28367a3a649f 100644
--- a/pkgs/by-name/sp/spice/package.nix
+++ b/pkgs/by-name/sp/spice/package.nix
@@ -29,11 +29,11 @@
 
 stdenv.mkDerivation rec {
   pname = "spice";
-  version = "0.15.2";
+  version = "0.16.0";
 
   src = fetchurl {
     url = "https://www.spice-space.org/download/releases/spice-server/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-bZ62EX8DkXRxxLwQAEq+z/SKefuF64WhxF8CM3cBW4E=";
+    sha256 = "sha256-Cm7JUo8FNxJhu7LUb/Nee1xF/4m7l1qZr5Wl8g/0cX0=";
   };
 
   patches = [
@@ -46,7 +46,6 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     python3
-    python3.pkgs.six
     python3.pkgs.pyparsing
   ];
 
@@ -85,9 +84,6 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs build-aux
-
-    # Forgotten in 0.15.2 tarball
-    sed -i /meson.add_dist_script/d meson.build
   '';
 
   postInstall = ''
