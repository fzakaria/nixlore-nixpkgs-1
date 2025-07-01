From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] aiger: install pkg-config file
Date: Tue, 01 Jul 2025 13:41:40 +0000
Message-ID: <421506.patch.86bb270cf016@nixpkgs.nixlore.dev>
In-Reply-To: <421506@nixpkgs.nixlore.dev>
References: <421506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421506/commits/86bb270cf0164155a6d5294ac666bf35d530d013
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and build a proper library instead of installing an object file
---
 pkgs/by-name/ai/aiger/package.nix     | 35 +++++++++++++++++++++++++--
 pkgs/by-name/li/lingeling/package.nix |  8 +++---
 2 files changed, 37 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ai/aiger/package.nix b/pkgs/by-name/ai/aiger/package.nix
index b43730ee7baa..00cdde0997ce 100644
--- a/pkgs/by-name/ai/aiger/package.nix
+++ b/pkgs/by-name/ai/aiger/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  copyPkgconfigItems,
+  makePkgconfigItem,
   picosat,
 }:
 
@@ -18,6 +20,31 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  nativeBuildInputs = [ copyPkgconfigItems ];
+
+  pkgconfigItems = [
+    (makePkgconfigItem {
+      name = "aiger";
+      inherit version;
+      cflags = [ "-I\${includedir}" ];
+      libs = [
+        "-L\${libdir}"
+        "-laiger"
+      ];
+      variables = {
+        includedir = "@includedir@";
+        libdir = "@libdir@";
+      };
+      inherit (meta) description;
+    })
+  ];
+
+  env = {
+    # copyPkgconfigItems will substitute these in the pkg-config file
+    includedir = "${placeholder "dev"}/include";
+    libdir = "${placeholder "lib"}/lib";
+  };
+
   configurePhase = ''
     # Set up picosat, so we can build 'aigbmc'
     mkdir ../picosat
@@ -27,13 +54,17 @@ stdenv.mkDerivation rec {
     ./configure.sh
   '';
 
+  postBuild = ''
+    $AR rcs libaiger.a aiger.o
+  '';
+
   installFlags = [ "PREFIX=${placeholder "out"}" ];
   postInstall = ''
     # test that installing picosat in configurePhase suceeded
     test -f $out/bin/aigbmc
 
-    install -m 440 -Dt $lib/lib aiger.o
-    install -m 440 -Dt $dev/include aiger.h
+    install -m 444 -Dt $lib/lib libaiger.a
+    install -m 444 -Dt $dev/include aiger.h
   '';
 
   outputs = [
diff --git a/pkgs/by-name/li/lingeling/package.nix b/pkgs/by-name/li/lingeling/package.nix
index 80cc5da336a0..ba9ba673027b 100644
--- a/pkgs/by-name/li/lingeling/package.nix
+++ b/pkgs/by-name/li/lingeling/package.nix
@@ -24,10 +24,10 @@ stdenv.mkDerivation {
     # doesn't handle real build products very well (it works on a build-time
     # dir, not installed copy)... This is so we can build 'blimc'
     substituteInPlace ./makefile \
-      --replace 'targets: liblgl.a' 'targets: liblgl.a blimc'      \
-      --replace '$(AIGER)/aiger.o'  '${aiger.lib}/lib/aiger.o'     \
-      --replace '$(AIGER)/aiger.h'  '${aiger.dev}/include/aiger.h' \
-      --replace '-I$(AIGER)'        '-I${aiger.dev}/include'
+      --replace-fail 'targets: liblgl.a' 'targets: liblgl.a blimc'      \
+      --replace-fail '$(AIGER)/aiger.o'  '${aiger.lib}/lib/libaiger.a'     \
+      --replace-fail '$(AIGER)/aiger.h'  '${aiger.dev}/include/aiger.h' \
+      --replace-fail '-I$(AIGER)'        '-I${aiger.dev}/include'
   '';
 
   installPhase = ''
