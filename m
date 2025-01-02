From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] fastjet-contrib: fix cross build
Date: Thu, 02 Jan 2025 14:38:32 +0000
Message-ID: <370256.patch.f01beefa3d3d@nixpkgs.nixlore.dev>
In-Reply-To: <370256@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256/commits/f01beefa3d3da9c1ea06947f0731166f9cda1ad9
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastjet-contrib/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastjet-contrib/package.nix b/pkgs/by-name/fa/fastjet-contrib/package.nix
index 4bb49c711d58..5e39dcb3b8fc 100644
--- a/pkgs/by-name/fa/fastjet-contrib/package.nix
+++ b/pkgs/by-name/fa/fastjet-contrib/package.nix
@@ -17,10 +17,12 @@ stdenv.mkDerivation rec {
   buildInputs = [ fastjet ];
 
   postPatch = ''
-    for f in Makefile.in */Makefile; do
+    for f in Makefile.in */Makefile scripts/internal/Template/Makefile; do
       substituteInPlace "$f" --replace "CXX=g++" ""
+      substituteInPlace "$f" --replace-quiet "ar " "${stdenv.cc.targetPrefix}ar "
+      substituteInPlace "$f" --replace-quiet "ranlib " "${stdenv.cc.targetPrefix}ranlib "
     done
-    patchShebangs ./utils/check.sh ./utils/install-sh
+    patchShebangs --build ./utils/check.sh ./utils/install-sh
   '';
 
   # Written in shell manually, does not support autoconf-style
@@ -28,6 +30,10 @@ stdenv.mkDerivation rec {
   #   Error: --build=x86_64-unknown-linux-gnu: unrecognised argument
   configurePlatforms = [ ];
 
+  configureFlags = [
+    "--fastjet-config=${lib.getExe' (lib.getDev fastjet) "fastjet-config"}"
+  ];
+
   enableParallelBuilding = true;
 
   doCheck = true;
