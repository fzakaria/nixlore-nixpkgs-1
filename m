From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] yodl: fix build on darwin
Date: Thu, 06 Jun 2024 05:29:02 +0000
Message-ID: <317651.patch.3106c3313987@nixpkgs.nixlore.dev>
In-Reply-To: <317651@nixpkgs.nixlore.dev>
References: <317651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317651/commits/3106c3313987a50443bf035c1d7a40e626426971
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/yodl/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/yodl/default.nix b/pkgs/development/tools/misc/yodl/default.nix
index 2eee78c1c19c..3d801d2a4a9f 100644
--- a/pkgs/development/tools/misc/yodl/default.nix
+++ b/pkgs/development/tools/misc/yodl/default.nix
@@ -22,7 +22,9 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     patchShebangs ./build
     patchShebangs scripts/
-    substituteInPlace INSTALL.im --replace /usr $out
+    substituteInPlace INSTALL.im \
+      --replace-fail /usr "$out" \
+      --replace-fail 'COMPILER = "gcc";' "COMPILER = \"$CC\";"
     substituteInPlace macros/rawmacros/startdoc.pl --replace /usr/bin/perl ${perl}/bin/perl
     substituteInPlace scripts/yodl2whatever.in --replace getopt ${util-linux}/bin/getopt
   '';
@@ -47,6 +49,6 @@ stdenv.mkDerivation rec {
     homepage = "https://fbb-git.gitlab.io/yodl/";
     license = licenses.gpl3;
     maintainers = with maintainers; [ pSub ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
