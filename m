From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libguestfs-with-appliance: use symlinkJoin; patch GUESTFS_DEFAULT_PATH
Date: Wed, 02 Oct 2024 19:03:49 +0000
Message-ID: <345999.patch.089488bf0f52@nixpkgs.nixlore.dev>
In-Reply-To: <345999@nixpkgs.nixlore.dev>
References: <345999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345999/commits/089488bf0f52989cc61c7ccb91e540e441fc99fc
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libguestfs/appliance.nix        | 21 ++++--
 .../libraries/libguestfs/default.nix          | 38 +++-------
 .../libguestfs_guestfs_path_section.patch     | 28 ++++++++
 .../libraries/libguestfs/with-appliance.nix   | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +-
 5 files changed, 124 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/development/libraries/libguestfs/libguestfs_guestfs_path_section.patch
 create mode 100644 pkgs/development/libraries/libguestfs/with-appliance.nix

diff --git a/pkgs/development/libraries/libguestfs/appliance.nix b/pkgs/development/libraries/libguestfs/appliance.nix
index 1cedb03cb764..e42a87347931 100644
--- a/pkgs/development/libraries/libguestfs/appliance.nix
+++ b/pkgs/development/libraries/libguestfs/appliance.nix
@@ -1,6 +1,7 @@
-{ lib
-, stdenvNoCC
-, fetchurl
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -15,8 +16,8 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out
-    cp README.fixed initrd kernel root $out
+    mkdir -p $out/lib/guestfs/
+    cp README.fixed initrd kernel root $out/lib/guestfs/
 
     runHook postInstall
   '';
@@ -24,8 +25,14 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     description = "VM appliance disk image used in libguestfs package";
     homepage = "https://libguestfs.org";
-    license = with licenses; [ gpl2Plus lgpl2Plus ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
+    license = with licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
     hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
   };
 }
diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
index 0b2b4278a65a..c4713a88530a 100644
--- a/pkgs/development/libraries/libguestfs/default.nix
+++ b/pkgs/development/libraries/libguestfs/default.nix
@@ -35,13 +35,13 @@
 , perlPackages
 , ocamlPackages
 , libtirpc
-, appliance ? null
 , javaSupport ? false
 , jdk
 , zstd
+, libguestfs
+, testers
 }:
 
-assert appliance == null || lib.isDerivation appliance;
 
 stdenv.mkDerivation rec {
   pname = "libguestfs";
@@ -114,6 +114,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals (!javaSupport) [ "--without-java" ];
   patches = [
     ./libguestfs-syms.patch
+    ./libguestfs_guestfs_path_section.patch
   ];
 
   createFindlibDestdir = true;
@@ -130,31 +131,12 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  postFixup = lib.optionalString (appliance != null) ''
-    mkdir -p $out/{lib,lib64}
-    ln -s ${appliance} $out/lib64/guestfs
-    ln -s ${appliance} $out/lib/guestfs
-  '';
-
-  doInstallCheck = appliance != null;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    export HOME=$(mktemp -d) # avoid access to /homeless-shelter/.guestfish
-
-    ${qemu}/bin/qemu-img create -f qcow2 disk1.img 10G
-
-    $out/bin/guestfish <<'EOF'
-    add-drive disk1.img
-    run
-    list-filesystems
-    part-disk /dev/sda mbr
-    mkfs ext2 /dev/sda1
-    list-filesystems
-    EOF
-
-    runHook postInstallCheck
-  '';
+  passthru.tests = {
+    version = testers.testVersion {
+      package = libguestfs;
+      command = "libguestfs-test-tool -V";
+    };
+  };
 
   meta = with lib; {
     description = "Tools for accessing and modifying virtual machine disk images";
@@ -162,7 +144,5 @@ stdenv.mkDerivation rec {
     homepage = "https://libguestfs.org/";
     maintainers = with maintainers; [ offline ];
     platforms = platforms.linux;
-    # this is to avoid "output size exceeded"
-    hydraPlatforms = if appliance != null then appliance.meta.hydraPlatforms else platforms.linux;
   };
 }
diff --git a/pkgs/development/libraries/libguestfs/libguestfs_guestfs_path_section.patch b/pkgs/development/libraries/libguestfs/libguestfs_guestfs_path_section.patch
new file mode 100644
index 000000000000..f266ac65e84f
--- /dev/null
+++ b/pkgs/development/libraries/libguestfs/libguestfs_guestfs_path_section.patch
@@ -0,0 +1,28 @@
+--- a/lib/handle.c
++++ b/lib/handle.c
+@@ -52,6 +52,8 @@ static pthread_mutex_t init_lock = PTHREAD_MUTEX_INITIALIZER;
+ 
+ static void init_libguestfs (void) __attribute__((constructor));
+ 
++const char guestfs_default_path[] __attribute__((section("guestfs_path_str"))) = GUESTFS_DEFAULT_PATH;
++
+ /**
+  * No initialization is required by libguestfs, but libvirt and
+  * libxml2 require initialization if they might be called from
+@@ -115,7 +117,7 @@ guestfs_create_flags (unsigned flags, ...)
+   /* Default is uniprocessor appliance. */
+   g->smp = 1;
+ 
+-  g->path = strdup (GUESTFS_DEFAULT_PATH);
++  g->path = strdup (guestfs_default_path);
+   if (!g->path) goto error;
+ 
+ #ifdef QEMU
+@@ -522,7 +524,7 @@ guestfs_impl_set_path (guestfs_h *g, const char *path)
+ 
+   g->path =
+     path == NULL ?
+-    safe_strdup (g, GUESTFS_DEFAULT_PATH) : safe_strdup (g, path);
++    safe_strdup (g, guestfs_default_path) : safe_strdup (g, path);
+   return 0;
+ }
diff --git a/pkgs/development/libraries/libguestfs/with-appliance.nix b/pkgs/development/libraries/libguestfs/with-appliance.nix
new file mode 100644
index 000000000000..e669bc12a885
--- /dev/null
+++ b/pkgs/development/libraries/libguestfs/with-appliance.nix
@@ -0,0 +1,72 @@
+{
+  pkgs,
+  libguestfs-appliance,
+  libguestfs,
+  qemu,
+  symlinkJoin,
+  makeWrapper,
+  binutils-unwrapped,
+  libguestfs-with-appliance,
+}:
+
+symlinkJoin rec {
+  pname = "libguestfs-with-appliance";
+  inherit (libguestfs) version;
+  name = "${pname}-${version}";
+
+  paths = [
+    libguestfs
+    libguestfs-appliance
+  ];
+  buildInputs = [
+    makeWrapper
+    binutils-unwrapped
+  ];
+  postBuild = ''
+    for bin in $out/bin/*; do
+      wrapProgram "$bin" --suffix LD_LIBRARY_PATH : ${placeholder "out"}/lib/
+    done
+
+    sofile=$(realpath $out/lib/libguestfs.so)
+    cp --no-preserve=mode "$sofile" .
+    copy_sofile=./$(basename "$sofile")
+
+    printf '${placeholder "out"}/lib/guestfs/\x00' > new_guestfs_default_path.bin
+    objcopy --update-section guestfs_path_str=new_guestfs_default_path.bin $copy_sofile
+
+    install -m 555  $copy_sofile $out/lib/
+  '';
+  passthru.tests = libguestfs.passthru.tests // {
+    libguestfs-test-tool = pkgs.runCommand "run-libguestfs-test-tool" { } ''
+      set -e
+      ${libguestfs-with-appliance}/bin/libguestfs-test-tool
+      touch $out
+    '';
+    diskFormat = pkgs.runCommand "format-disk" { } ''
+      set -e
+      export HOME=$(mktemp -d) # avoid access to /homeless-shelter/.guestfish
+      ${qemu}/bin/qemu-img create -f qcow2 disk1.img 10G
+
+      ${libguestfs-with-appliance}/bin/guestfish <<'EOF'
+      add-drive disk1.img
+      run
+      list-filesystems
+      part-disk /dev/sda mbr
+      mkfs ext2 /dev/sda1
+      list-filesystems
+      EOF
+      touch $out
+    '';
+  };
+
+  meta = {
+    hydraPlatforms = [ ];
+    inherit (libguestfs.meta)
+      description
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 271c5ee0343d..211d5f09d17d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21200,11 +21200,7 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook264;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
-  libguestfs-with-appliance = libguestfs.override {
-    appliance = libguestfs-appliance;
-    autoreconfHook = buildPackages.autoreconfHook264;
-  };
-
+  libguestfs-with-appliance = pkgs.callPackage ../development/libraries/libguestfs/with-appliance.nix { };
 
   libhangul = callPackage ../development/libraries/libhangul { };
 
