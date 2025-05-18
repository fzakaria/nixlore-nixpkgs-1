From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggobi: 2.11.0 -> 2.12.0-unstable-2024-06-29
Date: Sun, 18 May 2025 14:36:59 +0000
Message-ID: <408417.patch.00b44442b2b8@nixpkgs.nixlore.dev>
In-Reply-To: <408417@nixpkgs.nixlore.dev>
References: <408417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408417/commits/00b44442b2b834decf562ea1bcf66da60f54fb54
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggobi/package.nix | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gg/ggobi/package.nix b/pkgs/by-name/gg/ggobi/package.nix
index 14c7748c3b5b..6c317c75118b 100644
--- a/pkgs/by-name/gg/ggobi/package.nix
+++ b/pkgs/by-name/gg/ggobi/package.nix
@@ -1,30 +1,45 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   pkg-config,
   libxml2,
   gtk2,
+  autoconf,
+  automake,
+  libtool,
+  texliveFull,
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.1.11";
+  version = "2.1.12-unstable-2024-06-29";
   pname = "ggobi";
 
-  src = fetchurl {
-    url = "http://www.ggobi.org/downloads/ggobi-${version}.tar.bz2";
-    sha256 = "2c4ddc3ab71877ba184523e47b0637526e6f3701bd9afb6472e6dfc25646aed7";
+  src = fetchFromGitHub {
+    owner = "ggobi";
+    repo = "ggobi";
+    rev = "93a7148305778eb89bb838ea1b3228685a956f33";
+    hash = "sha256-pVzj4Q/FAGGPTt+b8U9GAock32XYBQW+HUWNHuBZiUE=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    automake
+    texliveFull
+  ];
   buildInputs = [
     libxml2
+    libtool
     gtk2
   ];
 
   configureFlags = [ "--with-all-plugins" ];
 
   hardeningDisable = [ "format" ];
+  preConfigure = ''
+    ./bootstrap
+  '';
 
   meta = with lib; {
     description = "Visualization program for exploring high-dimensional data";
