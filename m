From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] log4cplus: 2.1.1 -> 2.1.2
Date: Thu, 31 Oct 2024 06:39:42 +0000
Message-ID: <352543.patch.cc2ba7a1d349@nixpkgs.nixlore.dev>
In-Reply-To: <352543@nixpkgs.nixlore.dev>
References: <352543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352543/commits/cc2ba7a1d349758c0e53996700cd9079279441ee
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/log4cplus/log4cplus/releases/tag/REL_2_1_2
---
 pkgs/by-name/lo/log4cplus/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/log4cplus/package.nix b/pkgs/by-name/lo/log4cplus/package.nix
index 0dc8051c35f2..8dd86f47046e 100644
--- a/pkgs/by-name/lo/log4cplus/package.nix
+++ b/pkgs/by-name/lo/log4cplus/package.nix
@@ -1,14 +1,20 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, pkg-config }:
 
 stdenv.mkDerivation rec {
   pname = "log4cplus";
-  version = "2.1.1";
+  version = "2.1.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/log4cplus/log4cplus-${version}.tar.bz2";
-    sha256 = "sha256-ZZfeeCd15OD7qP3K2TjDcJ/YOagITEtu3648xQRuJog=";
+    hash = "sha256-JFDfu0qzXdLJ5k2MdQxRS/cpO4HY8yr3qxJEF/cK360=";
   };
 
+  nativeBuildInputs = [ pkg-config ];
+
+  enableParallelBuilding = true;
+
+  strictDeps = true;
+
   meta = {
     homepage = "http://log4cplus.sourceforge.net/";
     description = "Port the log4j library from Java to C++";
