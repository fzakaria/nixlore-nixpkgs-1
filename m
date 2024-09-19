From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] treewide: add `-fpermissive` due to configuration error with gcc_14
Date: Thu, 19 Sep 2024 03:42:37 +0000
Message-ID: <342949.patch.438ed81a3488@nixpkgs.nixlore.dev>
In-Reply-To: <342949@nixpkgs.nixlore.dev>
References: <342949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342949/commits/438ed81a348890b52bf5bf93de50e04406a532d4
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/directfb/default.nix | 6 +++++-
 pkgs/tools/cd-dvd/cdrtools/default.nix          | 4 ++++
 pkgs/tools/text/sgml/opensp/default.nix         | 4 ++++
 3 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/directfb/default.nix b/pkgs/development/libraries/directfb/default.nix
index be6a2da6566c..d761804cac23 100644
--- a/pkgs/development/libraries/directfb/default.nix
+++ b/pkgs/development/libraries/directfb/default.nix
@@ -65,7 +65,11 @@ stdenv.mkDerivation rec {
       libXrender
     ]);
 
-  NIX_LDFLAGS = "-lgcc_s";
+  env = {
+    NIX_LDFLAGS = "-lgcc_s";
+  } // lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-fpermissive";
+  };
 
   configureFlags = [
     "--enable-sdl"
diff --git a/pkgs/tools/cd-dvd/cdrtools/default.nix b/pkgs/tools/cd-dvd/cdrtools/default.nix
index 053aebecaf41..48763928a052 100644
--- a/pkgs/tools/cd-dvd/cdrtools/default.nix
+++ b/pkgs/tools/cd-dvd/cdrtools/default.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "GMAKE_NOWARN=true" "INS_BASE=/" "INS_RBASE=/" "DESTDIR=${placeholder "out"}" ];
 
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-fpermissive";
+  };
+
   enableParallelBuilding = false; # parallel building fails on some linux machines
 
   hardeningDisable = lib.optional stdenv.hostPlatform.isMusl "fortify";
diff --git a/pkgs/tools/text/sgml/opensp/default.nix b/pkgs/tools/text/sgml/opensp/default.nix
index a3915a2d664f..32b659d990f2 100644
--- a/pkgs/tools/text/sgml/opensp/default.nix
+++ b/pkgs/tools/text/sgml/opensp/default.nix
@@ -50,6 +50,10 @@ stdenv.mkDerivation rec {
   ++ lib.optional stdenv.cc.isClang autoreconfHook
   ++ lib.optionals stdenv.isCygwin [ autoconf automake libtool ];
 
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-fpermissive";
+  };
+
   doCheck = false; # fails
 
   meta = with lib; {
