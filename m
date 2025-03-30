From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mapnik: 4.0.5 -> 4.0.7
Date: Sun, 30 Mar 2025 17:35:12 +0000
Message-ID: <394681.patch.729c55e7cca1@nixpkgs.nixlore.dev>
In-Reply-To: <394681@nixpkgs.nixlore.dev>
References: <394681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394681/commits/729c55e7cca13544804184f45168cda3df24260d
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build for darwin (and all platforms using libc++ >= 19)
---
 pkgs/development/libraries/mapnik/default.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
index 5ac9522155f1..4769eb7ed11d 100644
--- a/pkgs/development/libraries/mapnik/default.nix
+++ b/pkgs/development/libraries/mapnik/default.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mapnik";
-  version = "4.0.5";
+  version = "4.0.7";
 
   src = fetchFromGitHub {
     owner = "mapnik";
     repo = "mapnik";
     rev = "v${version}";
-    hash = "sha256-pReoyMdu8RYrberKcwGw0DKmkxVRJezZYcPAM/UAn6o=";
+    hash = "sha256-gJktRWcJiSGxxjvWFt+Kl9d7g+TOSPk2PfGP0LIVxt4=";
     fetchSubmodules = true;
   };
 
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace configure \
-      --replace '$PYTHON scons/scons.py' ${buildPackages.scons}/bin/scons
+      --replace-fail '$PYTHON scons/scons.py' ${buildPackages.scons}/bin/scons
     rm -r scons
     # Remove bundled 'sparsehash' directory in favor of 'sparsehash' package
     rm -r deps/mapnik/sparsehash
@@ -134,15 +134,5 @@ stdenv.mkDerivation rec {
       ];
     license = licenses.lgpl21Plus;
     platforms = platforms.all;
-
-    # 29-03-2025: On darwin, the libc++ standard library is used to compile C++ programs.
-    # 29-03-2025: Since the base template for `std::char_traits` was removed in LLVM 19,
-    # 29-03-2025: usages of `boost::u32regex` will no longer compile.
-    # 29-03-2025: Linux builds do not fail as they use libstdc++, which has not removed
-    # 29-03-2025: such `std::char_trait` declarations.
-    #
-    # 29-03-2025: See https://github.com/mapnik/mapnik/issues/4499 for more information
-    # 29-03-2025: and a Minimal Reproducible Example.
-    badPlatforms = platforms.darwin;
   };
 }
