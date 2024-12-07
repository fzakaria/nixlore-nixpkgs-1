From: "Tim Deeb-Swihart" <tim@deebswih.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] Update shntool to patch bugs
Date: Sat, 07 Dec 2024 23:47:31 +0000
Message-ID: <362977.patch.f5b8a894bee3@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/f5b8a894bee387eb1dc24cac70b4b15000888e88
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shntool/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sh/shntool/package.nix b/pkgs/by-name/sh/shntool/package.nix
index 8b4f736ab1c3..51d8830736d5 100644
--- a/pkgs/by-name/sh/shntool/package.nix
+++ b/pkgs/by-name/sh/shntool/package.nix
@@ -1,19 +1,26 @@
-{ lib, stdenv, fetchurl, flac }:
+{ lib, stdenv, fetchFromGitLab, flac }:
 
-stdenv.mkDerivation {
-  version = "3.0.10";
+stdenv.mkDerivation rec {
+  version = "3.0.10+git20130108.4ca41f4-1";
   pname = "shntool";
 
-  src = fetchurl {
-    url = "http://www.etree.org/shnutils/shntool/dist/src/shntool-3.0.10.tar.gz";
-    sha256 = "00i1rbjaaws3drkhiczaign3lnbhr161b7rbnjr8z83w8yn2wc3l";
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "debian";
+    repo = "shntool";
+    rev = "debian/${version}";
+    sha256 = "sha256-Qn4LwVx34EhypiZDIxuveNhePigkuiICn1nBukoQf5Y=";
   };
 
   buildInputs = [ flac ];
 
+  prePatch = ''
+    patches=$(grep -v '#' ./debian/patches/series | while read patch; do echo "./debian/patches/$patch"; done | tr '\n' ' ')
+  '';
+
   meta = {
     description = "Multi-purpose WAVE data processing and reporting utility";
-    homepage = "http://www.etree.org/shnutils/shntool/";
+    homepage = "https://packages.qa.debian.org/s/shntool.html";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ jcumming ];
