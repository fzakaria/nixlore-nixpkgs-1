From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] aiger: 1.9.9 -> 1.9.20
Date: Tue, 01 Jul 2025 13:41:39 +0000
Message-ID: <421506.patch.2bbdb6d3fee7@nixpkgs.nixlore.dev>
In-Reply-To: <421506@nixpkgs.nixlore.dev>
References: <421506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421506/commits/2bbdb6d3fee7a1f5ed5de063ac298d1316299bfa
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aiger/package.nix | 43 ++++++++++---------------------
 1 file changed, 13 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ai/aiger/package.nix b/pkgs/by-name/ai/aiger/package.nix
index 328699070856..b43730ee7baa 100644
--- a/pkgs/by-name/ai/aiger/package.nix
+++ b/pkgs/by-name/ai/aiger/package.nix
@@ -1,24 +1,21 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   picosat,
 }:
 
 stdenv.mkDerivation rec {
   pname = "aiger";
-  version = "1.9.9";
+  version = "1.9.20";
 
-  src = fetchurl {
-    url = "https://fmv.jku.at/aiger/${pname}-${version}.tar.gz";
-    sha256 = "1ish0dw0nf9gyghxsdhpy1jjiy5wp54c993swp85xp7m6vdx6l0y";
+  src = fetchFromGitHub {
+    owner = "arminbiere";
+    repo = "aiger";
+    tag = "rel-${version}";
+    hash = "sha256-ggkxITuD8phq3VF6tGc/JWQGBhTfPxBdnRobKswYVa4=";
   };
 
-  patches = [
-    # Fix implicit declaration of `isatty`, which is an error with newer versions of clang.
-    ./fix-missing-header.patch
-  ];
-
   enableParallelBuilding = true;
 
   configurePhase = ''
@@ -30,27 +27,13 @@ stdenv.mkDerivation rec {
     ./configure.sh
   '';
 
-  installPhase = ''
-    mkdir -p $out/bin $dev/include $lib/lib
-
-    # Do the installation manually, as the Makefile has odd
-    # cyrillic characters, and this is easier than adding
-    # a whole .patch file.
-    BINS=( \
-      aigand aigdd aigflip aigfuzz aiginfo aigjoin   \
-      aigmiter aigmove aignm aigor aigreset aigsim   \
-      aigsplit aigstrip aigtoaig aigtoblif aigtocnf  \
-      aigtodot aigtosmv aigunconstraint aigunroll    \
-      andtoaig bliftoaig smvtoaig soltostim wrapstim \
-      aigbmc aigdep
-    )
-
-    for x in ''${BINS[*]}; do
-      install -m 755 -s $x $out/bin/$x
-    done
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+  postInstall = ''
+    # test that installing picosat in configurePhase suceeded
+    test -f $out/bin/aigbmc
 
-    cp -v aiger.o $lib/lib
-    cp -v aiger.h $dev/include
+    install -m 440 -Dt $lib/lib aiger.o
+    install -m 440 -Dt $dev/include aiger.h
   '';
 
   outputs = [
