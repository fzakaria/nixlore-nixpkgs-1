From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libguestfs-guestfsd: init at 1.50.1
Date: Thu, 03 Oct 2024 20:49:11 +0000
Message-ID: <346242.patch.1db760cfbea3@nixpkgs.nixlore.dev>
In-Reply-To: <346242@nixpkgs.nixlore.dev>
References: <346242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346242/commits/1db760cfbea3c095fad8c07aede0f26145b46a0e
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libguestfs/default.nix          | 191 ++++++++++++------
 .../guestfsd_skip_setenv_systemd.patch        |  19 ++
 pkgs/top-level/all-packages.nix               |   1 +
 3 files changed, 144 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/development/libraries/libguestfs/guestfsd_skip_setenv_systemd.patch

diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
index 0b2b4278a65a..24d30076800a 100644
--- a/pkgs/development/libraries/libguestfs/default.nix
+++ b/pkgs/development/libraries/libguestfs/default.nix
@@ -39,6 +39,7 @@
 , javaSupport ? false
 , jdk
 , zstd
+, guestfsdOnly ? false
 }:
 
 assert appliance == null || lib.isDerivation appliance;
@@ -53,46 +54,63 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook
-    bison
-    cdrkit
-    cpio
-    flex
-    getopt
-    gperf
-    makeWrapper
-    pkg-config
-    qemu
-    zstd
-  ] ++ (with perlPackages; [ perl libintl-perl GetoptLong ModuleBuild ])
-  ++ (with ocamlPackages; [ ocaml findlib ]);
-  buildInputs = [
-    libxcrypt
-    ncurses
-    jansson
-    pcre2
-    augeas
-    libxml2
-    acl
-    libcap
-    libcap_ng
-    libconfig
-    systemd
-    fuse
-    yajl
-    libvirt
-    gmp
-    readline
-    file
-    hivex
-    db
-    numactl
-    libapparmor
-    perlPackages.ModuleBuild
-    libtirpc
-  ] ++ (with ocamlPackages; [ ocamlbuild ocaml_libvirt gettext-stub ounit ])
-  ++ lib.optional javaSupport jdk;
+  nativeBuildInputs =
+    [
+      autoreconfHook
+      bison
+      cdrkit
+      cpio
+      flex
+      getopt
+      gperf
+      makeWrapper
+      pkg-config
+      qemu
+      zstd
+    ]
+    ++ (with perlPackages; [
+      perl
+      libintl-perl
+      GetoptLong
+      ModuleBuild
+    ])
+    ++ (with ocamlPackages; [
+      ocaml
+      findlib
+    ]);
+  buildInputs =
+    [
+      libxcrypt
+      ncurses
+      jansson
+      pcre2
+      augeas
+      libxml2
+      acl
+      libcap
+      libcap_ng
+      libconfig
+      systemd
+      fuse
+      yajl
+      libvirt
+      gmp
+      readline
+      file
+      (hivex.override { inherit ocamlPackages; })
+      db
+      numactl
+      libapparmor
+      perlPackages.ModuleBuild
+      libtirpc
+      zstd
+    ]
+    ++ (with ocamlPackages; [
+      ocamlbuild
+      ounit
+    ])
+    ++ lib.optional javaSupport jdk
+    ++ lib.optional guestfsdOnly [ ocamlPackages.augeas ];
 
   prePatch = ''
     # build-time scripts
@@ -106,14 +124,35 @@ stdenv.mkDerivation rec {
     # some scripts hardcore /usr/bin/env which is not available in the build env
     patchShebangs .
   '';
-  configureFlags = [
-    "--disable-appliance"
-    "--disable-daemon"
-    "--with-distro=NixOS"
-    "--with-guestfs-path=${placeholder "out"}/lib/guestfs"
-  ] ++ lib.optionals (!javaSupport) [ "--without-java" ];
+  configureFlags =
+    [
+      "--disable-appliance"
+      "--with-distro=NixOS"
+      "--with-guestfs-path=${placeholder "out"}/lib/guestfs"
+      "CPPFLAGS=-I${libxml2.dev}/include/libxml2"
+    ]
+    ++ lib.optionals (!guestfsdOnly) [ "--disable-daemon" ]
+    ++ lib.optionals guestfsdOnly [
+      "--enable-daemon"
+      "--enable-install-daemon"
+      "--without-qemu"
+      "--without-libvirt"
+      "--disable-fuse"
+      "--disable-erlang"
+      "--disable-gobject"
+      "--disable-golang"
+      "--disable-haskell"
+      "--disable-lua"
+      "--disable-ocaml"
+      "--disable-perl"
+      "--disable-php"
+      "--disable-python"
+      "--disable-ruby"
+    ]
+    ++ lib.optionals (!javaSupport) [ "--without-java" ];
   patches = [
     ./libguestfs-syms.patch
+    ./guestfsd_skip_setenv_systemd.patch
   ];
 
   createFindlibDestdir = true;
@@ -121,7 +160,14 @@ stdenv.mkDerivation rec {
   installFlags = [ "REALLY_INSTALL=yes" ];
   enableParallelBuilding = true;
 
-  postInstall = ''
+  installPhase = lib.optionals guestfsdOnly ''
+    mkdir -p $out
+    cd daemon
+    REALLY_INSTALL=yes make install
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionals (!guestfsdOnly) ''
     mv "$out/lib/ocaml/guestfs" "$OCAMLFIND_DESTDIR/guestfs"
     for bin in $out/bin/*; do
       wrapProgram "$bin" \
@@ -136,29 +182,40 @@ stdenv.mkDerivation rec {
     ln -s ${appliance} $out/lib/guestfs
   '';
 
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
+  doInstallCheck = (appliance != null) || guestfsdOnly;
+  installCheckPhase =
+    lib.optionalString (appliance != null) ''
+      runHook preInstallCheck
+
+      export HOME=$(mktemp -d) # avoid access to /homeless-shelter/.guestfish
+
+      ${qemu}/bin/qemu-img create -f qcow2 disk1.img 10G
+
+      $out/bin/guestfish <<'EOF'
+      add-drive disk1.img
+      run
+      list-filesystems
+      part-disk /dev/sda mbr
+      mkfs ext2 /dev/sda1
+      list-filesystems
+      EOF
+
+      runHook postInstallCheck
+    ''
+    + lib.optionalString guestfsdOnly ''
+      executable_count=$(find $out -type f -executable | wc -l)
+      if [ "$executable_count" -ne 1 ]; then
+        echo "Error: Expected exactly one executable (guestfsd), but found $executable_count executables."
+        exit 1
+      fi
+    '';
 
   meta = with lib; {
     description = "Tools for accessing and modifying virtual machine disk images";
-    license = with licenses; [ gpl2Plus lgpl21Plus ];
+    license = with licenses; [
+      gpl2Plus
+      lgpl21Plus
+    ];
     homepage = "https://libguestfs.org/";
     maintainers = with maintainers; [ offline ];
     platforms = platforms.linux;
diff --git a/pkgs/development/libraries/libguestfs/guestfsd_skip_setenv_systemd.patch b/pkgs/development/libraries/libguestfs/guestfsd_skip_setenv_systemd.patch
new file mode 100644
index 000000000000..d51527ce206c
--- /dev/null
+++ b/pkgs/development/libraries/libguestfs/guestfsd_skip_setenv_systemd.patch
@@ -0,0 +1,19 @@
+--- a/daemon/guestfsd.c
++++ b/daemon/guestfsd.c
+@@ -98,6 +98,7 @@ main (int argc, char *argv[])
+   int c;
+   const char *channel = NULL;
+   int listen_mode = 0;
++  const bool running_in_systemd = getenv ("INVOCATION_ID") != NULL;
+ 
+   ignore_value (chdir ("/"));
+ 
+@@ -181,7 +182,7 @@ main (int argc, char *argv[])
+    * environment is essentially empty.
+    * https://bugzilla.redhat.com/show_bug.cgi?id=502074#c5
+    */
+-  if (!test_mode)
++  if (!test_mode && !running_in_systemd)
+     setenv ("PATH", "/sbin:/usr/sbin:/bin:/usr/bin", 1);
+   setenv ("SHELL", "/bin/sh", 1);
+   setenv ("LC_ALL", "C", 1);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab19972dbaa7..2210a181aa11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21166,6 +21166,7 @@ with pkgs;
   libgudev = callPackage ../development/libraries/libgudev { };
 
   libguestfs-appliance = callPackage ../development/libraries/libguestfs/appliance.nix { };
+  libguestfs-guestfsd = libguestfs.override { guestfsdOnly = true; };
   libguestfs = callPackage ../development/libraries/libguestfs {
     autoreconfHook = buildPackages.autoreconfHook264;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
