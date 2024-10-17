From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] libguestfs: move to by-name
Date: Thu, 17 Oct 2024 18:28:57 +0000
Message-ID: <349339.patch.f3f93f946725@nixpkgs.nixlore.dev>
In-Reply-To: <349339@nixpkgs.nixlore.dev>
References: <349339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349339/commits/f3f93f9467254ffc751c1999abb19f0109d9464b
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libguestfs-appliance/package.nix       |  31 ++++
 .../li/libguestfs-with-appliance/package.nix  |   8 +
 .../li/libguestfs/libguestfs-syms.patch       |  13 ++
 pkgs/by-name/li/libguestfs/package.nix        | 172 ++++++++++++++++++
 .../libraries/libguestfs/appliance.nix        |  31 ----
 .../libraries/libguestfs/default.nix          | 168 -----------------
 .../libguestfs/libguestfs-syms.patch          |  13 --
 pkgs/top-level/all-packages.nix               |  11 --
 8 files changed, 224 insertions(+), 223 deletions(-)
 create mode 100644 pkgs/by-name/li/libguestfs-appliance/package.nix
 create mode 100644 pkgs/by-name/li/libguestfs-with-appliance/package.nix
 create mode 100644 pkgs/by-name/li/libguestfs/libguestfs-syms.patch
 create mode 100644 pkgs/by-name/li/libguestfs/package.nix
 delete mode 100644 pkgs/development/libraries/libguestfs/appliance.nix
 delete mode 100644 pkgs/development/libraries/libguestfs/default.nix
 delete mode 100644 pkgs/development/libraries/libguestfs/libguestfs-syms.patch

diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
new file mode 100644
index 000000000000..1cedb03cb764
--- /dev/null
+++ b/pkgs/by-name/li/libguestfs-appliance/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "libguestfs-appliance";
+  version = "1.46.0";
+
+  src = fetchurl {
+    url = "http://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
+    hash = "sha256-p1UN5wv3y+V5dFMG5yM3bVf1vaoDzQnVv9apfwC4gNg=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp README.fixed initrd kernel root $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "VM appliance disk image used in libguestfs package";
+    homepage = "https://libguestfs.org";
+    license = with licenses; [ gpl2Plus lgpl2Plus ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
+  };
+}
diff --git a/pkgs/by-name/li/libguestfs-with-appliance/package.nix b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
new file mode 100644
index 000000000000..bd7d524d4a05
--- /dev/null
+++ b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
@@ -0,0 +1,8 @@
+{
+libguestfs,
+libguestfs-appliance,
+}:
+
+libguestfs.override {
+    appliance = libguestfs-appliance;
+}
\ No newline at end of file
diff --git a/pkgs/by-name/li/libguestfs/libguestfs-syms.patch b/pkgs/by-name/li/libguestfs/libguestfs-syms.patch
new file mode 100644
index 000000000000..09c4b1393ce7
--- /dev/null
+++ b/pkgs/by-name/li/libguestfs/libguestfs-syms.patch
@@ -0,0 +1,13 @@
+diff --git a/lib/Makefile.am b/lib/Makefile.am
+--- a/lib/Makefile.am
++++ b/lib/Makefile.am
+@@ -168,8 +168,7 @@ libguestfs_la_LIBADD = \
+ # Force libtool to name the library 'libguestfs.so.0.$(MAX_PROC_NR).0'.
+ # Include the version script to limit which symbols are exported.
+ libguestfs_la_LDFLAGS = \
+-	-version-info $(MAX_PROC_NR):0:$(MAX_PROC_NR) \
+-	$(VERSION_SCRIPT_FLAGS)$(srcdir)/libguestfs.syms
++	-version-info $(MAX_PROC_NR):0:$(MAX_PROC_NR)
+ 
+ if HAVE_FUSE
+ # XXX Unfortunately FUSE_CFLAGS defines _FILE_OFFSET_BITS=64.
diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
new file mode 100644
index 000000000000..79bb6bd388c6
--- /dev/null
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -0,0 +1,172 @@
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, autoreconfHook
+, makeWrapper
+, libxcrypt
+, ncurses
+, cpio
+, gperf
+, cdrkit
+, flex
+, bison
+, qemu
+, pcre2
+, augeas
+, libxml2
+, acl
+, libcap
+, libcap_ng
+, libconfig
+, systemd
+, fuse
+, yajl
+, libvirt
+, hivex
+, db
+, gmp
+, readline
+, file
+, numactl
+, libapparmor
+, jansson
+, getopt
+, perlPackages
+, ocaml-ng
+, libtirpc
+, appliance ? null
+, javaSupport ? false
+, jdk
+, zstd
+}:
+
+assert appliance == null || lib.isDerivation appliance;
+
+let
+  # GetoptLong not avaible with newer ocaml
+  ocamlPackages' = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation rec {
+  pname = "libguestfs";
+  version = "1.50.1";
+
+  src = fetchurl {
+    url = "https://libguestfs.org/download/${lib.versions.majorMinor version}-stable/${pname}-${version}.tar.gz";
+    sha256 = "sha256-Xmhx6I+C5SHjHUQt5qELZJcCN8t5VumdEXsSO1hWWm8=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    bison
+    cdrkit
+    cpio
+    flex
+    getopt
+    gperf
+    makeWrapper
+    pkg-config
+    qemu
+    zstd
+  ] ++ (with perlPackages; [ perl libintl-perl GetoptLong ModuleBuild ])
+  ++ (with ocamlPackages'; [ ocaml findlib ]);
+  buildInputs = [
+    libxcrypt
+    ncurses
+    jansson
+    pcre2
+    augeas
+    libxml2
+    acl
+    libcap
+    libcap_ng
+    libconfig
+    systemd
+    fuse
+    yajl
+    libvirt
+    gmp
+    readline
+    file
+    hivex
+    db
+    numactl
+    libapparmor
+    perlPackages.ModuleBuild
+    libtirpc
+  ] ++ (with ocamlPackages'; [ ocamlbuild ocaml_libvirt gettext-stub ounit ])
+  ++ lib.optional javaSupport jdk;
+
+  prePatch = ''
+    # build-time scripts
+    substituteInPlace run.in        --replace '#!/bin/bash' '#!${stdenv.shell}'
+    substituteInPlace ocaml-link.sh.in --replace '#!/bin/bash' '#!${stdenv.shell}'
+
+    # $(OCAMLLIB) is read-only "${ocamlPackages'.ocaml}/lib/ocaml"
+    substituteInPlace ocaml/Makefile.am            --replace '$(DESTDIR)$(OCAMLLIB)' '$(out)/lib/ocaml'
+    substituteInPlace ocaml/Makefile.in            --replace '$(DESTDIR)$(OCAMLLIB)' '$(out)/lib/ocaml'
+
+    # some scripts hardcore /usr/bin/env which is not available in the build env
+    patchShebangs .
+  '';
+  configureFlags = [
+    "--disable-appliance"
+    "--disable-daemon"
+    "--with-distro=NixOS"
+    "--with-guestfs-path=${placeholder "out"}/lib/guestfs"
+  ] ++ lib.optionals (!javaSupport) [ "--without-java" ];
+  patches = [
+    ./libguestfs-syms.patch
+  ];
+
+  createFindlibDestdir = true;
+
+  installFlags = [ "REALLY_INSTALL=yes" ];
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    mv "$out/lib/ocaml/guestfs" "$OCAMLFIND_DESTDIR/guestfs"
+    for bin in $out/bin/*; do
+      wrapProgram "$bin" \
+        --prefix PATH     : "$out/bin:${hivex}/bin:${qemu}/bin" \
+        --prefix PERL5LIB : "$out/${perlPackages.perl.libPrefix}"
+    done
+  '';
+
+  postFixup = lib.optionalString (appliance != null) ''
+    mkdir -p $out/{lib,lib64}
+    ln -s ${appliance} $out/lib64/guestfs
+    ln -s ${appliance} $out/lib/guestfs
+  '';
+
+  doInstallCheck = appliance != null;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    export HOME=$(mktemp -d) # avoid access to /homeless-shelter/.guestfish
+
+    ${qemu}/bin/qemu-img create -f qcow2 disk1.img 10G
+
+    $out/bin/guestfish <<'EOF'
+    add-drive disk1.img
+    run
+    list-filesystems
+    part-disk /dev/sda mbr
+    mkfs ext2 /dev/sda1
+    list-filesystems
+    EOF
+
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    description = "Tools for accessing and modifying virtual machine disk images";
+    license = with licenses; [ gpl2Plus lgpl21Plus ];
+    homepage = "https://libguestfs.org/";
+    maintainers = with maintainers; [ offline ];
+    platforms = platforms.linux;
+    # this is to avoid "output size exceeded"
+    hydraPlatforms = if appliance != null then appliance.meta.hydraPlatforms else platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/libguestfs/appliance.nix b/pkgs/development/libraries/libguestfs/appliance.nix
deleted file mode 100644
index 1cedb03cb764..000000000000
--- a/pkgs/development/libraries/libguestfs/appliance.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchurl
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "libguestfs-appliance";
-  version = "1.46.0";
-
-  src = fetchurl {
-    url = "http://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
-    hash = "sha256-p1UN5wv3y+V5dFMG5yM3bVf1vaoDzQnVv9apfwC4gNg=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp README.fixed initrd kernel root $out
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "VM appliance disk image used in libguestfs package";
-    homepage = "https://libguestfs.org";
-    license = with licenses; [ gpl2Plus lgpl2Plus ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
-    hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
-  };
-}
diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
deleted file mode 100644
index 0b2b4278a65a..000000000000
--- a/pkgs/development/libraries/libguestfs/default.nix
+++ /dev/null
@@ -1,168 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, pkg-config
-, autoreconfHook
-, makeWrapper
-, libxcrypt
-, ncurses
-, cpio
-, gperf
-, cdrkit
-, flex
-, bison
-, qemu
-, pcre2
-, augeas
-, libxml2
-, acl
-, libcap
-, libcap_ng
-, libconfig
-, systemd
-, fuse
-, yajl
-, libvirt
-, hivex
-, db
-, gmp
-, readline
-, file
-, numactl
-, libapparmor
-, jansson
-, getopt
-, perlPackages
-, ocamlPackages
-, libtirpc
-, appliance ? null
-, javaSupport ? false
-, jdk
-, zstd
-}:
-
-assert appliance == null || lib.isDerivation appliance;
-
-stdenv.mkDerivation rec {
-  pname = "libguestfs";
-  version = "1.50.1";
-
-  src = fetchurl {
-    url = "https://libguestfs.org/download/${lib.versions.majorMinor version}-stable/${pname}-${version}.tar.gz";
-    sha256 = "sha256-Xmhx6I+C5SHjHUQt5qELZJcCN8t5VumdEXsSO1hWWm8=";
-  };
-
-  strictDeps = true;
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
-
-  prePatch = ''
-    # build-time scripts
-    substituteInPlace run.in        --replace '#!/bin/bash' '#!${stdenv.shell}'
-    substituteInPlace ocaml-link.sh.in --replace '#!/bin/bash' '#!${stdenv.shell}'
-
-    # $(OCAMLLIB) is read-only "${ocamlPackages.ocaml}/lib/ocaml"
-    substituteInPlace ocaml/Makefile.am            --replace '$(DESTDIR)$(OCAMLLIB)' '$(out)/lib/ocaml'
-    substituteInPlace ocaml/Makefile.in            --replace '$(DESTDIR)$(OCAMLLIB)' '$(out)/lib/ocaml'
-
-    # some scripts hardcore /usr/bin/env which is not available in the build env
-    patchShebangs .
-  '';
-  configureFlags = [
-    "--disable-appliance"
-    "--disable-daemon"
-    "--with-distro=NixOS"
-    "--with-guestfs-path=${placeholder "out"}/lib/guestfs"
-  ] ++ lib.optionals (!javaSupport) [ "--without-java" ];
-  patches = [
-    ./libguestfs-syms.patch
-  ];
-
-  createFindlibDestdir = true;
-
-  installFlags = [ "REALLY_INSTALL=yes" ];
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    mv "$out/lib/ocaml/guestfs" "$OCAMLFIND_DESTDIR/guestfs"
-    for bin in $out/bin/*; do
-      wrapProgram "$bin" \
-        --prefix PATH     : "$out/bin:${hivex}/bin:${qemu}/bin" \
-        --prefix PERL5LIB : "$out/${perlPackages.perl.libPrefix}"
-    done
-  '';
-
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
-
-  meta = with lib; {
-    description = "Tools for accessing and modifying virtual machine disk images";
-    license = with licenses; [ gpl2Plus lgpl21Plus ];
-    homepage = "https://libguestfs.org/";
-    maintainers = with maintainers; [ offline ];
-    platforms = platforms.linux;
-    # this is to avoid "output size exceeded"
-    hydraPlatforms = if appliance != null then appliance.meta.hydraPlatforms else platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/libguestfs/libguestfs-syms.patch b/pkgs/development/libraries/libguestfs/libguestfs-syms.patch
deleted file mode 100644
index 09c4b1393ce7..000000000000
--- a/pkgs/development/libraries/libguestfs/libguestfs-syms.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/lib/Makefile.am b/lib/Makefile.am
---- a/lib/Makefile.am
-+++ b/lib/Makefile.am
-@@ -168,8 +168,7 @@ libguestfs_la_LIBADD = \
- # Force libtool to name the library 'libguestfs.so.0.$(MAX_PROC_NR).0'.
- # Include the version script to limit which symbols are exported.
- libguestfs_la_LDFLAGS = \
--	-version-info $(MAX_PROC_NR):0:$(MAX_PROC_NR) \
--	$(VERSION_SCRIPT_FLAGS)$(srcdir)/libguestfs.syms
-+	-version-info $(MAX_PROC_NR):0:$(MAX_PROC_NR)
- 
- if HAVE_FUSE
- # XXX Unfortunately FUSE_CFLAGS defines _FILE_OFFSET_BITS=64.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89501790ab91..800fe80c9cc8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21010,17 +21010,6 @@ with pkgs;
 
   libgudev = callPackage ../development/libraries/libgudev { };
 
-  libguestfs-appliance = callPackage ../development/libraries/libguestfs/appliance.nix { };
-  libguestfs = callPackage ../development/libraries/libguestfs {
-    autoreconfHook = buildPackages.autoreconfHook264;
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-  libguestfs-with-appliance = libguestfs.override {
-    appliance = libguestfs-appliance;
-    autoreconfHook = buildPackages.autoreconfHook264;
-  };
-
-
   libhangul = callPackage ../development/libraries/libhangul { };
 
   libharu = callPackage ../development/libraries/libharu { };
