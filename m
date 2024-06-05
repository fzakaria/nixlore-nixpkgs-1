From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Wed, 05 Jun 2024 12:54:17 +0000
Message-ID: <314998.c2149792217@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2149792217
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to do a more thorough review when I have time and #299623 is done.

Fortunately, #299623 is no longer a dependency for building this PR (i.e. building `pkgsStatic.qemu-user`). You can safely ignore it. (I guess the commit messages didn't make this clear, sorry.)
Please give this a look when you find the time and motivation.

> Needs to be rebased. There shouldn't be a commit like b7c0c9f — updates that need to be made should just be folded into the appropriate commits.

I decided to take this a step further and squash all commits and rewrote the commit message accordingly, since they didn't made sense in isolation. Do tell if you want me to undo this.

---

This caused all kinds of changes, which are hard to understand with force-push + rebase. Here's the diff between "after rebase" and "now":
```patch
diff --git a/pkgs/applications/virtualization/qemu/aio-find-static-library.patch b/pkgs/applications/virtualization/qemu/aio-find-static-library.patch
deleted file mode 100644
index 5faf0693dc10..000000000000
--- a/pkgs/applications/virtualization/qemu/aio-find-static-library.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/meson.build b/meson.build
-index c9c3217ba4..1a8de03f4e 100644
---- a/meson.build
-+++ b/meson.build
-@@ -986,7 +986,8 @@ zlib = dependency('zlib', required: true)
- libaio = not_found
- if not get_option('linux_aio').auto() or have_block
-   libaio = cc.find_library('aio', has_headers: ['libaio.h'],
--                           required: get_option('linux_aio'))
-+                           required: get_option('linux_aio'),
-+                           dirs: [get_option('linux_aio_path')])
- endif
- 
- linux_io_uring_test = '''
-diff --git a/meson_options.txt b/meson_options.txt
-index 0a99a059ec..84d2449de9 100644
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -186,6 +186,7 @@ option('libusb', type : 'feature', value : 'auto',
-        description: 'libusb support for USB passthrough')
- option('linux_aio', type : 'feature', value : 'auto',
-        description: 'Linux AIO support')
-+option('linux_aio_path', type: 'string', value: '', description: 'Path for libaio.a')
- option('linux_io_uring', type : 'feature', value : 'auto',
-        description: 'Linux io_uring support')
- option('lzfse', type : 'feature', value : 'auto',
diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 82c59d0ad52c..92c9d0d56a8b 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -5,45 +5,53 @@
 , makeWrapper, removeReferencesTo
 , attr, libcap, libcap_ng, socat, libslirp
 , CoreServices, Cocoa, Hypervisor, rez, setfile, vmnet
-, guestAgentSupport ? (with stdenv.hostPlatform; isLinux || isNetBSD || isOpenBSD || isSunOS || isWindows) && !toolsOnly
-, numaSupport ? stdenv.isLinux && !stdenv.isAarch32 && !toolsOnly, numactl
-, seccompSupport ? stdenv.isLinux && !toolsOnly, libseccomp
-, alsaSupport ? lib.hasSuffix "linux" stdenv.hostPlatform.system && !nixosTestRunner && !toolsOnly
-, pulseSupport ? !stdenv.isDarwin && !nixosTestRunner && !toolsOnly, libpulseaudio
-, pipewireSupport ? !stdenv.isDarwin && !nixosTestRunner && !toolsOnly, pipewire
-, sdlSupport ? !stdenv.isDarwin && !nixosTestRunner && !toolsOnly, SDL2, SDL2_image
-, jackSupport ? !stdenv.isDarwin && !nixosTestRunner && !toolsOnly, libjack2
-, gtkSupport ? !stdenv.isDarwin && !xenSupport && !nixosTestRunner && !toolsOnly, gtk3, gettext, vte, wrapGAppsHook3
-, vncSupport ? !nixosTestRunner && !toolsOnly, libjpeg, libpng
-, smartcardSupport ? !nixosTestRunner && !toolsOnly, libcacard
-, spiceSupport ? true && !nixosTestRunner && !toolsOnly, spice, spice-protocol
-, ncursesSupport ? !nixosTestRunner && !toolsOnly, ncurses
+, guestAgentSupport ? (with stdenv.hostPlatform; isLinux || isNetBSD || isOpenBSD || isSunOS || isWindows) && !minimal
+, numaSupport ? stdenv.isLinux && !stdenv.isAarch32 && !minimal, numactl
+, seccompSupport ? stdenv.isLinux && !minimal, libseccomp
+, alsaSupport ? lib.hasSuffix "linux" stdenv.hostPlatform.system && !nixosTestRunner && !minimal
+, pulseSupport ? !stdenv.isDarwin && !nixosTestRunner && !minimal, libpulseaudio
+, pipewireSupport ? !stdenv.isDarwin && !nixosTestRunner && !minimal, pipewire
+, sdlSupport ? !stdenv.isDarwin && !nixosTestRunner && !minimal, SDL2, SDL2_image
+, jackSupport ? !stdenv.isDarwin && !nixosTestRunner && !minimal, libjack2
+, gtkSupport ? !stdenv.isDarwin && !xenSupport && !nixosTestRunner && !minimal, gtk3, gettext, vte, wrapGAppsHook3
+, vncSupport ? !nixosTestRunner && !minimal, libjpeg, libpng
+, smartcardSupport ? !nixosTestRunner && !minimal, libcacard
+, spiceSupport ? true && !nixosTestRunner && !minimal, spice, spice-protocol
+, ncursesSupport ? !nixosTestRunner && !minimal, ncurses
 , usbredirSupport ? spiceSupport, usbredir
 , xenSupport ? false, xen
 , cephSupport ? false, ceph
 , glusterfsSupport ? false, glusterfs, libuuid
 , openGLSupport ? sdlSupport, mesa, libepoxy, libdrm
-, rutabagaSupport ? openGLSupport && !toolsOnly && lib.meta.availableOn stdenv.hostPlatform rutabaga_gfx, rutabaga_gfx
+, rutabagaSupport ? openGLSupport && !minimal && lib.meta.availableOn stdenv.hostPlatform rutabaga_gfx, rutabaga_gfx
 , virglSupport ? openGLSupport, virglrenderer
-, libiscsiSupport ? !toolsOnly, libiscsi
+, libiscsiSupport ? !minimal, libiscsi
 , smbdSupport ? false, samba
-, tpmSupport ? !toolsOnly
-, uringSupport ? stdenv.isLinux, liburing
-, canokeySupport ? !toolsOnly, canokey-qemu
-, capstoneSupport ? !toolsOnly, capstone
+, tpmSupport ? !minimal
+, uringSupport ? stdenv.isLinux && !userOnly, liburing
+, canokeySupport ? !minimal, canokey-qemu
+, capstoneSupport ? !minimal, capstone
 , pluginsSupport ? !stdenv.hostPlatform.isStatic
-, enableDocs ? true
-, enableTools ? true
-, enableBlobs ? true
+, enableDocs ? !minimal || toolsOnly
+, enableTools ? !minimal || toolsOnly
+, enableBlobs ? !minimal || toolsOnly
 , hostCpuOnly ? false
 , hostCpuTargets ? (if toolsOnly
                     then [ ]
                     else if hostCpuOnly
                     then (lib.optional stdenv.isx86_64 "i386-softmmu"
                           ++ ["${stdenv.hostPlatform.qemuArch}-softmmu"])
-                    else null)
+                    else if userOnly
+                    then map (system: (lib.systems.elaborate { inherit system; }).qemuArch + "-linux-user") [
+                      "aarch64-linux" "armv7l-linux"
+                      "i386-linux" "x86_64-linux"
+                      "powerpc-linux" "powerpc64-linux" "powerpc64le-linux"
+                      "riscv32-linux" "riscv64-linux"
+                    ] else null)
 , nixosTestRunner ? false
 , toolsOnly ? false
+, userOnly ? false
+, minimal ? toolsOnly || userOnly
 , gitUpdater
 , qemu-utils # for tests attribute
 }:
@@ -70,21 +78,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     makeWrapper removeReferencesTo
-    pkg-config flex bison dtc meson ninja
+    pkg-config flex bison meson ninja
 
     # Don't change this to python3 and python3.pkgs.*, breaks cross-compilation
     python3Packages.python
   ]
     ++ lib.optionals gtkSupport [ wrapGAppsHook3 ]
-    ++ lib.optionals enableDocs [ python3Packages.sphinx python3Packages.sphinx-rtd-theme ]
+    ++ lib.optionals enableDocs [ texinfo python3Packages.sphinx python3Packages.sphinx-rtd-theme ]
     ++ lib.optionals hexagonSupport [ glib ]
-    ++ lib.optionals stdenv.isDarwin [ sigtool ];
+    ++ lib.optionals stdenv.isDarwin [ sigtool ]
+    ++ lib.optionals (!userOnly) [ dtc ];
 
-  buildInputs = [ dtc zlib glib pixman
+  buildInputs = [ zlib glib pixman
     vde2 lzo snappy libtasn1
     gnutls nettle curl libslirp
   ]
-    ++ lib.optionals enableDocs [ texinfo ]
     ++ lib.optionals ncursesSupport [ ncurses ]
     ++ lib.optionals stdenv.isDarwin [ CoreServices Cocoa Hypervisor rez setfile vmnet ]
     ++ lib.optionals seccompSupport [ libseccomp ]
@@ -99,7 +107,8 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals smartcardSupport [ libcacard ]
     ++ lib.optionals spiceSupport [ spice-protocol spice ]
     ++ lib.optionals usbredirSupport [ usbredir ]
-    ++ lib.optionals stdenv.isLinux [ libaio libcap_ng libcap attr ]
+    ++ lib.optionals stdenv.isLinux [ libcap_ng libcap attr ]
+    ++ lib.optionals (stdenv.isLinux && !userOnly) [ libaio ]
     ++ lib.optionals xenSupport [ xen ]
     ++ lib.optionals cephSupport [ ceph ]
     ++ lib.optionals glusterfsSupport [ glusterfs libuuid ]
@@ -110,7 +119,8 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals smbdSupport [ samba ]
     ++ lib.optionals uringSupport [ liburing ]
     ++ lib.optionals canokeySupport [ canokey-qemu ]
-    ++ lib.optionals capstoneSupport [ capstone ];
+    ++ lib.optionals capstoneSupport [ capstone ]
+    ++ lib.optionals (!userOnly) [ dtc ];
 
   dontUseMesonConfigure = true; # meson's configurePhase isn't compatible with qemu build
   dontAddStaticConfigureFlags = true;
@@ -142,13 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
       revert = true;
     })
   ]
-  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch
-
-  ## FIXME: libaio does not provide a pkg-info file;
-  # and meson does not support static libraries lookup path using -L, relying on LIBRARY_PATH (https://github.com/mesonbuild/meson/issues/10172);
-  # and musl-gcc does not support LIBRARY_PATH overrides (https://www.openwall.com/lists/musl/2017/02/22/7);
-  # so we have to patch the meson.build to add the libaio path to the search path manually.
-  ++ lib.optional stdenv.hostPlatform.isStatic ./aio-find-static-library.patch;
+  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
 
   postPatch = ''
     # Otherwise tries to ensure /var/run exists.
@@ -184,7 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional usbredirSupport "--enable-usb-redir"
     ++ lib.optional (hostCpuTargets != null) "--target-list=${lib.concatStringsSep "," hostCpuTargets}"
     ++ lib.optionals stdenv.isDarwin [ "--enable-cocoa" "--enable-hvf" ]
-    ++ lib.optional stdenv.isLinux "--enable-linux-aio"
+    ++ lib.optional (stdenv.isLinux && !userOnly) "--enable-linux-aio"
     ++ lib.optional gtkSupport "--enable-gtk"
     ++ lib.optional xenSupport "--enable-xen"
     ++ lib.optional cephSupport "--enable-rbd"
@@ -199,12 +203,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional capstoneSupport "--enable-capstone"
     ++ lib.optional (!pluginsSupport) "--disable-plugins"
     ++ lib.optional (!enableBlobs) "--disable-install-blobs"
-    ++ lib.optionals stdenv.hostPlatform.isStatic [
-      "--static"
-      # FIXME: "multiple definition of `strtoll'" with libnbcompat
-      "--extra-ldflags=-Wl,--allow-multiple-definition"
-      "-Dlinux_aio_path=${libaio}/lib"
-    ];
+    ++ lib.optional stdenv.hostPlatform.isStatic "--static";
 
   dontWrapGApps = true;
 
@@ -228,6 +227,11 @@ stdenv.mkDerivation (finalAttrs: {
     for f in $out/bin/qemu-system-*; do
       wrapGApp $f
     done
+  '' + lib.optionalString stdenv.hostPlatform.isStatic ''
+    # HACK: Otherwise the result will have the entire buildinput closure
+    # injected by the pkgsStatic stdenv
+    # <https://github.com/NixOS/nixpkgs/issues/83667>
+    rm -f $out/nix-support/propagated-build-inputs
   '';
   preBuild = "cd build";
 
@@ -267,10 +271,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   # Add a ‘qemu-kvm’ wrapper for compatibility/convenience.
-  postInstall = lib.optionalString (!toolsOnly) ''
-    if [ -f $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} ]; then
-      ln -s $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} $out/bin/qemu-kvm
-    fi
+  postInstall = lib.optionalString (!minimal) ''
+    ln -s $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} $out/bin/qemu-kvm
   '';
 
   passthru = {
@@ -298,7 +300,13 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.unix;
   }
   # toolsOnly: Does not have qemu-kvm and there's no main support tool
-  // lib.optionalAttrs (!toolsOnly) {
+  # userOnly: There's one qemu-<arch> for every architecture
+  // lib.optionalAttrs (!toolsOnly && !userOnly) {
     mainProgram = "qemu-kvm";
+  }
+  # userOnly: Only meaningful on linux
+  // lib.optionalAttrs userOnly {
+    platforms = lib.platforms.linux;
+    description = "QEMU User space emulator - launch executables compiled for one CPU on another CPU";
   };
 })
diff --git a/pkgs/applications/virtualization/qemu/user.nix b/pkgs/applications/virtualization/qemu/user.nix
deleted file mode 100644
index eeb9199ec6d4..000000000000
--- a/pkgs/applications/virtualization/qemu/user.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-# When used from pkgsStatic, this provides qemu-user-static
-{
-  lib,
-  qemu,
-}:
-
-let
-
-  qemuUserPlatforms = [
-    "aarch64-linux"
-    "armv7l-linux"
-    "i386-linux"
-    "powerpc-linux"
-    "powerpc64-linux"
-    "powerpc64le-linux"
-    "riscv32-linux"
-    "riscv64-linux"
-    "x86_64-linux"
-  ];
-
-  qemuTargets = map (system: (lib.systems.elaborate { inherit system; }).qemuArch + "-linux-user") qemuUserPlatforms;
-
-  qemuUser = (qemu.override {
-    guestAgentSupport = false;
-    numaSupport = false;
-    seccompSupport = false;
-    alsaSupport = false;
-    pulseSupport = false;
-    sdlSupport = false;
-    jackSupport = false;
-    pipewireSupport = false;
-    gtkSupport = false;
-    vncSupport = false;
-    smartcardSupport = false;
-    spiceSupport = false;
-    ncursesSupport = false;
-    libiscsiSupport = false;
-    smbdSupport = false;
-    tpmSupport = false;
-    uringSupport = false;
-    capstoneSupport = false;
-    enableDocs = false;
-    enableTools = false;
-    enableBlobs = false;
-    hostCpuTargets = qemuTargets;
-  }).overrideAttrs (old: {
-    # HACK: Otherwise the result will have the entire buildinput closure
-    # injected by the pkgsStatic stdenv
-    # <https://github.com/NixOS/nixpkgs/issues/83667>
-    postFixup = (old.postFixup or "") + ''
-      rm -f $out/nix-support/propagated-build-inputs
-    '';
-
-    meta = old.meta // {
-      platforms = lib.platforms.linux;
-      description = "QEMU User space emulator - launch executables compiled for one CPU on another CPU";
-    };
-  });
-in qemuUser // {
-  passthru = (qemuUser.passthru or {}) // {
-    inherit qemuUserPlatforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9331dcac3146..ee5901d479d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33863,7 +33863,9 @@ with pkgs;
   };
 
   # variant of qemu building user space emulator only - intended to be used from pkgsStatic
-  qemu-user = callPackage ../applications/virtualization/qemu/user.nix {};
+  qemu-user = qemu.override {
+    userOnly = true;
+  };
 
   canokey-qemu = callPackage ../applications/virtualization/qemu/canokey-qemu.nix { };
 
```
