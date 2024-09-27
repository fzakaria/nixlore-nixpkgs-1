From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcl-9_0: init
Date: Fri, 27 Sep 2024 09:45:03 +0000
Message-ID: <344852.patch.6ae6cbedad66@nixpkgs.nixlore.dev>
In-Reply-To: <344852@nixpkgs.nixlore.dev>
References: <344852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344852/commits/6ae6cbedad66db12bb2aa4a91a2913dc88ff1f06
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/9.0.nix     | 16 ++++++++++++
 pkgs/development/interpreters/tcl/generic.nix | 26 +++++++++++++++++--
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 41 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/interpreters/tcl/9.0.nix

diff --git a/pkgs/development/interpreters/tcl/9.0.nix b/pkgs/development/interpreters/tcl/9.0.nix
new file mode 100644
index 000000000000..48a9570675a1
--- /dev/null
+++ b/pkgs/development/interpreters/tcl/9.0.nix
@@ -0,0 +1,16 @@
+{ callPackage, fetchzip, ... }@args:
+
+callPackage ./generic.nix (
+  args
+  // rec {
+    release = "9.0";
+    version = "${release}.0";
+
+    # Note: when updating, the hash in pkgs/development/libraries/tk/9.0.nix must also be updated!
+
+    src = fetchzip {
+      url = "mirror://sourceforge/tcl/tcl${version}-src.tar.gz";
+      sha256 = "sha256-QaPSY6kfxyc3x+2ptzEmN2puZ0gSFSeeNjPuxsVKXYE=";
+    };
+  }
+)
diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 5df6fb28a304..7746034c357d 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, callPackage, makeSetupHook, runCommand
-, tzdata
+, tzdata, zip, zlib
 
 # Version specific stuff
 , release, version, src
@@ -24,17 +24,39 @@ let
           --replace "/usr/local/etc/zoneinfo" ""
       '';
 
+      nativeBuildInputs = lib.optionals (lib.versionAtLeast version "9.0") [
+        # Only used to detect the presence of zlib. Could be replaced with a stub.
+        zip
+      ];
+
+      buildInputs = lib.optionals (lib.versionAtLeast version "9.0") [
+        zlib
+      ];
+
       preConfigure = ''
         cd unix
       '';
 
-      configureFlags = [
+      # Note: pre-9.0 flags are temporarily interspersed to avoid a mass rebuild.
+      configureFlags = lib.optionals (lib.versionOlder version "9.0") [
         "--enable-threads"
+      ] ++ [
         # Note: using $out instead of $man to prevent a runtime dependency on $man.
         "--mandir=${placeholder "out"}/share/man"
+      ] ++ lib.optionals (lib.versionOlder version "9.0") [
         "--enable-man-symlinks"
         # Don't install tzdata because NixOS already has a more up-to-date copy.
         "--with-tzdata=no"
+      ] ++ lib.optionals (lib.versionAtLeast version "9.0") [
+        # By default, tcl libraries get zipped and embedded into libtcl*.so,
+        # which gets `zipfs mount`ed at runtime. This is fragile (for example
+        # stripping the .so removes the zip trailer), so we install them as
+        # traditional files.
+        # This might make tcl slower to start from slower storage on cold cache,
+        # however according to my benchmarks on fast storage and warm cache
+        # tcl built with --disable-zipfs actually starts in half the time.
+        "--disable-zipfs"
+      ] ++ [
         "tcl_cv_strtod_unbroken=ok"
       ] ++ lib.optional stdenv.hostPlatform.is64bit "--enable-64bit";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93aa314ef3d8..14b55251e2c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16628,6 +16628,7 @@ with pkgs;
   tcl = tcl-8_6;
   tcl-8_5 = callPackage ../development/interpreters/tcl/8.5.nix { };
   tcl-8_6 = callPackage ../development/interpreters/tcl/8.6.nix { };
+  tcl-9_0 = callPackage ../development/interpreters/tcl/9.0.nix { };
 
   tclreadline = callPackage ../development/interpreters/tclreadline { };
 
