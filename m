From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] liblzf: clean up comments and unused imports
Date: Thu, 27 Feb 2025 23:09:42 +0000
Message-ID: <385666.patch.5fafaeecb38c@nixpkgs.nixlore.dev>
In-Reply-To: <385666@nixpkgs.nixlore.dev>
References: <385666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385666/commits/5fafaeecb38c1cf1bf49e1a55dd96aabf18dba77
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblzf/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
index 6b6cee936dbe..c515045a725b 100644
--- a/pkgs/by-name/li/liblzf/package.nix
+++ b/pkgs/by-name/li/liblzf/package.nix
@@ -1,15 +1,12 @@
 {
   lib,
   stdenv,
-  autoreconfHook,
   fetchDebianPatch,
   fetchpatch,
   fetchurl,
   pkg-config,
   testers,
   validatePkgConfig,
-  writeText,
-
   autoconf,
   automake,
   libtool,
@@ -17,7 +14,6 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblzf";
   version = "3.6";
-  # used for changelog
 
   src = fetchurl {
     url = "http://dist.schmorp.de/liblzf/liblzf-${finalAttrs.version}.tar.gz";
@@ -33,20 +29,17 @@ stdenv.mkDerivation (finalAttrs: {
     })
     (
       let
-        name = "liblzf-3.6-autoconf-20140314.patch";
+        patchName = "liblzf-3.6-autoconf-20140314.patch";
       in
       fetchpatch {
-        inherit name;
-        url = "https://src.fedoraproject.org/rpms/liblzf/raw/53da654eead51a24ac81a28e1b1c531eb1afab28/f/${name}";
+        inherit patchName;
+        url = "https://src.fedoraproject.org/rpms/liblzf/raw/53da654eead51a24ac81a28e1b1c531eb1afab28/f/${patchName}";
         hash = "sha256-rkhI8w0HV3fGiDfHiXBzrnxqGDE/Yo5ntePrsscMiyg=";
-        # relative = true;
-        # stripLen = 1;
       }
     )
   ];
 
   nativeBuildInputs = [
-    # autoreconfHook
     autoconf
     automake
     libtool
