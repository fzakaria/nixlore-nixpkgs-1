From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] xen: move generic files to generic/ directory
Date: Sun, 11 Aug 2024 16:59:56 +0000
Message-ID: <333948.patch.a52df9cf48d0@nixpkgs.nixlore.dev>
In-Reply-To: <333948@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948/commits/a52df9cf48d0d2f61e2ea7819c634a2123e8b64f
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most patches used in the Xen build are generic, so let's keep everything
that applies to all versions in one folder.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../virtualization/xen/4.16/default.nix       |   4 +-
 .../virtualization/xen/4.17/default.nix       |   4 +-
 .../virtualization/xen/4.18/default.nix       |   4 +-
 .../virtualization/xen/4.19/default.nix       |   4 +-
 .../applications/virtualization/xen/README.md |   2 +-
 .../virtualization/xen/generic.nix            | 690 ------------------
 .../virtualization/xen/generic/default.nix    | 690 ++++++++++++++++++
 .../virtualization/xen/generic/patches.nix    | 152 ++++
 .../virtualization/xen/patches.nix            | 152 ----
 .../applications/virtualization/xen/update.sh |   6 +-
 10 files changed, 854 insertions(+), 854 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/xen/generic.nix
 create mode 100644 pkgs/applications/virtualization/xen/generic/default.nix
 create mode 100644 pkgs/applications/virtualization/xen/generic/patches.nix
 delete mode 100644 pkgs/applications/virtualization/xen/patches.nix

diff --git a/pkgs/applications/virtualization/xen/4.16/default.nix b/pkgs/applications/virtualization/xen/4.16/default.nix
index e67b2b052a6e..88b4946ef712 100644
--- a/pkgs/applications/virtualization/xen/4.16/default.nix
+++ b/pkgs/applications/virtualization/xen/4.16/default.nix
@@ -7,7 +7,7 @@
 }@genericDefinition:
 
 let
-  upstreamPatches = import ../patches.nix {
+  upstreamPatches = import ../generic/patches.nix {
     inherit lib;
     inherit fetchpatch;
   };
@@ -19,7 +19,7 @@ let
   ];
 in
 
-callPackage (import ../generic.nix {
+callPackage (import ../generic/default.nix {
   branch = "4.16";
   version = "4.16.6";
   latest = false;
diff --git a/pkgs/applications/virtualization/xen/4.17/default.nix b/pkgs/applications/virtualization/xen/4.17/default.nix
index a179ac94d9c2..31b12685271c 100644
--- a/pkgs/applications/virtualization/xen/4.17/default.nix
+++ b/pkgs/applications/virtualization/xen/4.17/default.nix
@@ -7,7 +7,7 @@
 }@genericDefinition:
 
 let
-  upstreamPatches = import ../patches.nix {
+  upstreamPatches = import ../generic/patches.nix {
     inherit lib;
     inherit fetchpatch;
   };
@@ -20,7 +20,7 @@ let
   ];
 in
 
-callPackage (import ../generic.nix {
+callPackage (import ../generic/default.nix {
   branch = "4.17";
   version = "4.17.4";
   latest = false;
diff --git a/pkgs/applications/virtualization/xen/4.18/default.nix b/pkgs/applications/virtualization/xen/4.18/default.nix
index 292d55058e7b..0494a2d054e0 100644
--- a/pkgs/applications/virtualization/xen/4.18/default.nix
+++ b/pkgs/applications/virtualization/xen/4.18/default.nix
@@ -7,7 +7,7 @@
 }@genericDefinition:
 
 let
-  upstreamPatches = import ../patches.nix {
+  upstreamPatches = import ../generic/patches.nix {
     inherit lib;
     inherit fetchpatch;
   };
@@ -20,7 +20,7 @@ let
   ];
 in
 
-callPackage (import ../generic.nix {
+callPackage (import ../generic/default.nix {
   branch = "4.18";
   version = "4.18.2";
   latest = false;
diff --git a/pkgs/applications/virtualization/xen/4.19/default.nix b/pkgs/applications/virtualization/xen/4.19/default.nix
index 278c40121433..469302f14b2b 100644
--- a/pkgs/applications/virtualization/xen/4.19/default.nix
+++ b/pkgs/applications/virtualization/xen/4.19/default.nix
@@ -7,7 +7,7 @@
 }@genericDefinition:
 
 let
-  upstreamPatches = import ../patches.nix {
+  upstreamPatches = import ../generic/patches.nix {
     inherit lib;
     inherit fetchpatch;
   };
@@ -19,7 +19,7 @@ let
   ];
 in
 
-callPackage (import ../generic.nix {
+callPackage (import ../generic/default.nix {
   branch = "4.19";
   version = "4.19.0";
   latest = true;
diff --git a/pkgs/applications/virtualization/xen/README.md b/pkgs/applications/virtualization/xen/README.md
index c059808dcecb..5f16607b25cb 100644
--- a/pkgs/applications/virtualization/xen/README.md
+++ b/pkgs/applications/virtualization/xen/README.md
@@ -118,7 +118,7 @@ are requested by the main Xen build.
 Building `xen.efi` requires an `ld` with PE support.[^2]
 
 We use a `makeFlag` to override the `$LD` environment variable to point to our
-patched `efiBinutils`. For more information, see the comment in `./generic.nix`.
+patched `efiBinutils`. For more information, see the comment in `./generic/default.nix`.
 
 > [!TIP]
 > If you are certain you will not be running Xen in an x86 EFI environment, disable
diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
deleted file mode 100644
index b8672770e5bd..000000000000
--- a/pkgs/applications/virtualization/xen/generic.nix
+++ /dev/null
@@ -1,690 +0,0 @@
-versionDefinition:
-{
-  lib,
-  stdenv,
-  autoPatchelfHook,
-  cmake,
-  ninja,
-  pkg-config,
-  testers,
-  which,
-
-  fetchgit,
-  fetchFromGitHub,
-
-  # Xen
-  acpica-tools,
-  bison,
-  bzip2,
-  dev86,
-  e2fsprogs,
-  flex,
-  libnl,
-  libuuid,
-  lzo,
-  ncurses,
-  ocamlPackages,
-  perl,
-  python311Packages,
-  systemdMinimal,
-  xz,
-  yajl,
-  zlib,
-  zstd,
-
-  # Xen Optional
-  withInternalQEMU ? true,
-  pixman,
-  glib,
-
-  withInternalSeaBIOS ? true,
-  withSeaBIOS ? !withInternalSeaBIOS,
-  seabios,
-
-  withInternalOVMF ? true,
-  withOVMF ? !withInternalOVMF,
-  OVMF,
-  nasm,
-
-  withInternalIPXE ? true,
-  withIPXE ? !withInternalIPXE,
-  ipxe,
-
-  withFlask ? false,
-  checkpolicy,
-
-  efiVendor ? "nixos", # Allow downstreams with custom branding to quickly override the EFI Vendor string.
-  withEFI ? true,
-  binutils-unwrapped,
-
-  # Documentation
-  fig2dev,
-  imagemagick,
-  pandoc,
-
-  # Scripts
-  bridge-utils,
-  coreutils,
-  diffutils,
-  gawk,
-  gnugrep,
-  gnused,
-  inetutils,
-  iproute2,
-  iptables,
-  multipath-tools,
-  nbd,
-  openvswitch,
-  util-linux,
-  ...
-}@packageDefinition:
-
-let
-  #TODO: fix paths instead.
-  scriptEnvPath = lib.strings.concatMapStringsSep ":" (x: "${x}/bin") [
-    bridge-utils
-    coreutils
-    diffutils
-    gawk
-    gnugrep
-    gnused
-    inetutils
-    iproute2
-    iptables
-    multipath-tools
-    nbd
-    openvswitch
-    perl
-    util-linux
-    which
-  ];
-
-  inherit (versionDefinition) branch;
-  inherit (versionDefinition) version;
-  inherit (versionDefinition) latest;
-  inherit (versionDefinition) pkg;
-  pname = "xen";
-
-  # Sources needed to build tools and firmwares.
-  prefetchedSources =
-    lib.attrsets.optionalAttrs withInternalQEMU {
-      qemu-xen = {
-        src = fetchgit {
-          url = "https://xenbits.xen.org/git-http/qemu-xen.git";
-          fetchSubmodules = true;
-          inherit (pkg.qemu) rev;
-          inherit (pkg.qemu) hash;
-        };
-        patches = lib.lists.optionals (lib.attrsets.hasAttrByPath [ "patches" ] pkg.qemu) pkg.qemu.patches;
-        postPatch = ''
-          substituteInPlace scripts/tracetool.py \
-            --replace-fail "/usr/bin/env python" "${python311Packages.python}/bin/python"
-        '';
-      };
-    }
-    // lib.attrsets.optionalAttrs withInternalSeaBIOS {
-      "firmware/seabios-dir-remote" = {
-        src = fetchgit {
-          url = "https://xenbits.xen.org/git-http/seabios.git";
-          inherit (pkg.seaBIOS) rev;
-          inherit (pkg.seaBIOS) hash;
-        };
-        patches = lib.lists.optionals (lib.attrsets.hasAttrByPath [
-          "patches"
-        ] pkg.seaBIOS) pkg.seaBIOS.patches;
-      };
-    }
-    // lib.attrsets.optionalAttrs withInternalOVMF {
-      "firmware/ovmf-dir-remote" = {
-        src = fetchgit {
-          url = "https://xenbits.xen.org/git-http/ovmf.git";
-          fetchSubmodules = true;
-          inherit (pkg.ovmf) rev;
-          inherit (pkg.ovmf) hash;
-        };
-        patches = lib.lists.optionals (lib.attrsets.hasAttrByPath [ "patches" ] pkg.ovmf) pkg.ovmf.patches;
-        postPatch = ''
-          substituteInPlace \
-            OvmfPkg/build.sh BaseTools/BinWrappers/PosixLike/{AmlToC,BrotliCompress,build,GenFfs,GenFv,GenFw,GenSec,LzmaCompress,TianoCompress,Trim,VfrCompile} \
-          --replace-fail "/usr/bin/env bash" ${stdenv.shell}
-        '';
-      };
-    }
-    // lib.attrsets.optionalAttrs withInternalIPXE {
-      "firmware/etherboot/ipxe.git" = {
-        src = fetchFromGitHub {
-          owner = "ipxe";
-          repo = "ipxe";
-          inherit (pkg.ipxe) rev;
-          inherit (pkg.ipxe) hash;
-        };
-        patches = lib.lists.optionals (lib.attrsets.hasAttrByPath [ "patches" ] pkg.ipxe) pkg.ipxe.patches;
-      };
-    };
-  withPrefetchedSources =
-    sourcePkg: lib.strings.concatLines (lib.attrsets.mapAttrsToList sourcePkg prefetchedSources);
-
-  # Sometimes patches are sourced through a path, like ./0000-xen.patch.
-  # This would break the patch attribute parser functions, so we normalise
-  # all patches sourced through paths by setting them to a { type = "path"; }
-  # attribute set.
-  # Patches from fetchpatch are already attribute sets.
-  normalisedPatchList = builtins.map (
-    patch:
-    if !builtins.isAttrs patch then
-      if builtins.isPath patch then
-        { type = "path"; }
-      else
-        throw "xen/generic.nix: normalisedPatchList attempted to normalise something that is not a Path or an Attribute Set."
-    else
-      patch
-  ) pkg.xen.patches;
-
-  # Simple counter for the number of attrsets (patches) in the patches list after normalisation.
-  numberOfPatches = lib.lists.count (patch: builtins.isAttrs patch) normalisedPatchList;
-
-  # builtins.elemAt's index begins at 0, so we subtract 1 from the number of patches in order to
-  # produce the range that will be used in the following builtin.map calls.
-  availablePatchesToTry = lib.lists.range 0 (numberOfPatches - 1);
-
-  # Takes in an attrByPath input, and outputs the attribute value for each patch in a list.
-  # If a patch does not have a given attribute, returns `null`. Use lib.lists.remove null
-  # to remove these junk values, if necessary.
-  retrievePatchAttributes =
-    attributeName:
-    builtins.map (
-      x: lib.attrsets.attrByPath attributeName null (builtins.elemAt normalisedPatchList x)
-    ) availablePatchesToTry;
-
-  # Produces a list of newline-separated strings that lists the vulnerabilities this
-  # Xen is NOT affected by, due to the applied Xen Security Advisory patches. This is
-  # then used in meta.longDescription, to let users know their Xen is patched against
-  # known vulnerabilities, as the package version isn't always the best indicator.
-  #
-  # Produces something like this: (one string for each XSA)
-  #  * [Xen Security Advisory #1](https://xenbits.xenproject.org/xsa/advisory-1.html): **Title for XSA.**
-  #  >Description of issue in XSA
-  #Extra lines
-  #are not indented,
-  #but markdown should be
-  #fine with it.
-  #  Fixes:
-  #  * [CVE-1999-00001](https://www.cve.org/CVERecord?id=CVE-1999-00001)
-  #  * [CVE-1999-00002](https://www.cve.org/CVERecord?id=CVE-1999-00002)
-  #  * [CVE-1999-00003](https://www.cve.org/CVERecord?id=CVE-1999-00003)
-  writeAdvisoryDescription =
-    if (lib.lists.remove null (retrievePatchAttributes [ "xsa" ]) != [ ]) then
-      lib.lists.zipListsWith (a: b: a + b)
-        (lib.lists.zipListsWith (a: b: a + "**" + b + ".**\n  >")
-          (lib.lists.zipListsWith (a: b: "* [Xen Security Advisory #" + a + "](" + b + "): ")
-            (lib.lists.remove null (retrievePatchAttributes [ "xsa" ]))
-            (
-              lib.lists.remove null (retrievePatchAttributes [
-                "meta"
-                "homepage"
-              ])
-            )
-          )
-          (
-            lib.lists.remove null (retrievePatchAttributes [
-              "meta"
-              "description"
-            ])
-          )
-        )
-        (
-          lib.lists.remove null (retrievePatchAttributes [
-            "meta"
-            "longDescription"
-          ])
-        )
-    else
-      [ ];
-
-  withTools =
-    attr: file:
-    withPrefetchedSources (
-      name: source:
-      lib.strings.optionalString (builtins.hasAttr attr source) ''
-        echo "processing ${name}"
-        __do() {
-          cd "tools/${name}"
-          ${file name source}
-        }
-        ( __do )
-      ''
-    );
-
-  # Originally, there were two versions of binutils being used: the standard one and
-  # this patched one. Unfortunately, that required patches to the Xen Makefiles, and
-  # quickly became too complex to maintain. The new solution is to simply build this
-  # efi-binutils derivation and use it for the whole build process, except if
-  # enableEFI is disabled; it'll then use `binutils`.
-  efiBinutils = binutils-unwrapped.overrideAttrs (oldAttrs: {
-    name = "efi-binutils";
-    configureFlags = oldAttrs.configureFlags ++ [ "--enable-targets=x86_64-pep" ];
-    doInstallCheck = false; # We get a spurious failure otherwise, due to a host/target mismatch.
-  });
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname;
-  inherit version;
-
-  outputs = [
-    "out" # TODO: Split $out in $bin for binaries and $lib for libraries.
-    "man" # Manual pages for Xen userspace utilities.
-    "doc" # The full Xen documentation in HTML format.
-    "dev" # Development headers.
-    "boot" # xen.gz kernel, policy file if Flask is enabled, xen.efi if EFI is enabled.
-  ];
-
-  # Main Xen source.
-  src = fetchgit {
-    url = "https://xenbits.xen.org/git-http/xen.git";
-    inherit (pkg.xen) rev;
-    inherit (pkg.xen) hash;
-  };
-
-  # Gets the patches from the pkg.xen.patches attribute from the versioned files.
-  patches = lib.lists.optionals (lib.attrsets.hasAttrByPath [ "patches" ] pkg.xen) pkg.xen.patches;
-
-  nativeBuildInputs =
-    [
-      autoPatchelfHook
-      bison
-      cmake
-      fig2dev
-      imagemagick # Causes build failures in Hydra related to fig generation if not included.
-      flex
-      pandoc
-      pkg-config
-    ]
-    ++ lib.lists.optionals withInternalQEMU [
-      ninja
-      python311Packages.sphinx
-    ];
-  buildInputs =
-    [
-      # Xen
-      acpica-tools
-      bzip2
-      dev86
-      e2fsprogs.dev
-      libnl
-      libuuid
-      lzo
-      ncurses
-      perl
-      python311Packages.python
-      xz
-      yajl
-      zlib
-      zstd
-
-      # oxenstored
-      ocamlPackages.findlib
-      ocamlPackages.ocaml
-      systemdMinimal
-
-      # Python Fixes
-      python311Packages.wrapPython
-    ]
-    ++ lib.lists.optionals withInternalQEMU [
-      glib
-      pixman
-    ]
-    ++ lib.lists.optional withInternalOVMF nasm
-    ++ lib.lists.optional withFlask checkpolicy;
-
-  configureFlags =
-    [ "--enable-systemd" ]
-    ++ lib.lists.optional (!withInternalQEMU) "--with-system-qemu"
-
-    ++ lib.lists.optional withSeaBIOS "--with-system-seabios=${seabios}/share/seabios"
-    ++ lib.lists.optional (!withInternalSeaBIOS && !withSeaBIOS) "--disable-seabios"
-
-    ++ lib.lists.optional withOVMF "--with-system-ovmf=${OVMF.firmware}"
-    ++ lib.lists.optional withInternalOVMF "--enable-ovmf"
-
-    ++ lib.lists.optional withIPXE "--with-system-ipxe=${ipxe}"
-    ++ lib.lists.optional withInternalIPXE "--enable-ipxe";
-
-  makeFlags =
-    [
-      "PREFIX=$(out)"
-      "CONFIG_DIR=/etc"
-      "XEN_EXTFILES_URL=\\$(XEN_ROOT)/xen_ext_files"
-      "XEN_SCRIPT_DIR=$(CONFIG_DIR)/xen/scripts"
-      "BASH_COMPLETION_DIR=$(PREFIX)/share/bash-completion/completions"
-    ]
-    ++ lib.lists.optionals withEFI [
-      "EFI_VENDOR=${efiVendor}"
-      "INSTALL_EFI_STRIP=1"
-      "LD=${efiBinutils}/bin/ld" # See the comment in the efiBinutils definition above.
-    ]
-    # These flags set the CONFIG_* options in /boot/xen.config
-    # and define if the default policy file is built. However,
-    # the Flask binaries always get compiled by default.
-    ++ lib.lists.optionals withFlask [
-      "XSM_ENABLE=y"
-      "FLASK_ENABLE=y"
-    ]
-    ++ (pkg.xen.makeFlags or [ ]);
-
-  buildFlags = [
-    "xen" # Build the Xen Hypervisor.
-    "tools" # Build the userspace tools, such as `xl`.
-    "docs" # Build the Xen Documentation
-    # TODO: Enable the Stubdomains target. This requires another pre-fetched source: mini-os. Currently, Xen appears to build a limited version of stubdomains which does not include mini-os.
-    # "stubdom"
-  ];
-
-  enableParallelBuilding = true;
-
-  env.NIX_CFLAGS_COMPILE = builtins.toString (
-    [
-      "-Wno-error=maybe-uninitialized"
-      "-Wno-error=array-bounds"
-    ]
-    ++ lib.lists.optionals withInternalOVMF [
-      "-Wno-error=format-security"
-      "-Wno-error=use-after-free"
-      "-Wno-error=vla-parameter"
-      "-Wno-error=dangling-pointer"
-      "-Wno-error=stringop-overflow"
-    ]
-  );
-
-  dontUseCmakeConfigure = true;
-  dontUseNinjaBuild = withInternalQEMU;
-
-  prePatch =
-    # Xen's stubdoms, tools and firmwares need various sources that
-    # are usually fetched at build time using wget and git. We can't
-    # have that, so we pre-fetch them in the versioned Nix expressions,
-    # and produce fake wget and git executables for debugging purposes.
-    #
-    # We also produce a fake hostname executable to prevent spurious
-    # command-not-found errors during compilation.
-    #
-    # The snippet below produces executables that simply print in stdout
-    # what they were supposed to fetch, and exit gracefully.
-    ''
-      mkdir fake-bin
-
-      cat > fake-bin/wget << EOF
-      #!${stdenv.shell} -e
-      echo ===== FAKE WGET: Not fetching \$*
-      [ -e \$3 ]
-      EOF
-
-      cat > fake-bin/git << EOF
-      #!${stdenv.shell}
-      echo ===== FAKE GIT: Not cloning \$*
-      [ -e \$3 ]
-      EOF
-
-      cat > fake-bin/hostname << EOF
-      #!${stdenv.shell}
-      echo ${efiVendor}
-      [ -e \$3 ]
-      EOF
-
-      chmod +x fake-bin/*
-      export PATH=$PATH:$PWD/fake-bin
-    ''
-
-    # Remove in-tree QEMU sources, as we either pre-fetch them through
-    # the versioned Nix expressions if withInternalQEMU is true, or we
-    # don't build QEMU at all if withInternalQEMU is false.
-    + ''
-      rm --recursive --force tools/qemu-xen tools/qemu-xen-traditional
-    ''
-
-    # The following expression moves the sources we fetched in the
-    # versioned Nix expressions to their correct locations inside
-    # the Xen source tree.
-    + ''
-      ${withPrefetchedSources (
-        name: source: ''
-          echo "Copying pre-fetched source: ${source.src} -> tools/${name}"
-          cp --recursive ${source.src} tools/${name}
-          chmod --recursive +w tools/${name}
-        ''
-      )}
-    '';
-
-  postPatch =
-    # The following patch forces Xen to install xen.efi on $out/boot
-    # instead of $out/boot/efi/efi/nixos, as the latter directory
-    # would otherwise need to be created manually. This also creates
-    # a more consistent output for downstreams who override the
-    # efiVendor attribute above.
-    ''
-      substituteInPlace xen/Makefile \
-        --replace-fail "\$(D)\$(EFI_MOUNTPOINT)/efi/\$(EFI_VENDOR)/\$(T)-\$(XEN_FULLVERSION).efi" \
-                  "\$(D)\$(BOOT_DIR)/\$(T)-\$(XEN_FULLVERSION).efi"
-    ''
-
-    # The following patch fixes the call to /bin/mkdir on the
-    # launch_xenstore.sh helper script.
-    + ''
-      substituteInPlace tools/hotplug/Linux/launch-xenstore.in \
-        --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir"
-    ''
-
-    # The following expression fixes the paths called by Xen's systemd
-    # units, so we can use them in the NixOS module.
-    + ''
-      substituteInPlace \
-        tools/hotplug/Linux/systemd/{xen-init-dom0,xen-qemu-dom0-disk-backend,xenconsoled,xendomains,xenstored}.service.in \
-        --replace-fail /bin/grep ${gnugrep}/bin/grep
-      substituteInPlace \
-       tools/hotplug/Linux/systemd/{xen-qemu-dom0-disk-backend,xenconsoled}.service.in \
-        --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir"
-    ''
-
-    # The following expression applies the patches defined on each
-    # prefetchedSources attribute.
-    + ''
-      ${withTools "patches" (
-        name: source: ''
-          ${lib.strings.concatMapStringsSep "\n" (patch: ''
-            echo "Patching with ${patch}"
-            patch --strip 1 < ${patch}
-          '') source.patches}
-        ''
-      )}
-
-           ${withTools "postPatch" (name: source: source.postPatch)}
-
-           ${pkg.xen.postPatch or ""}
-    '';
-
-  preBuild = lib.lists.optionals (lib.attrsets.hasAttrByPath [ "preBuild" ] pkg.xen) pkg.xen.preBuild;
-
-  postBuild = ''
-    ${withTools "buildPhase" (name: source: source.buildPhase)}
-
-    ${pkg.xen.postBuild or ""}
-  '';
-
-  installPhase =
-    let
-      cpFlags = builtins.toString [
-        "--preserve=mode,ownership,timestamps,link"
-        "--recursive"
-        "--verbose"
-        "--no-dereference"
-      ];
-    in
-    # Run the preInstall tasks.
-    ''
-      runHook preInstall
-    ''
-
-    # Create $out directories and copy build output.
-    + ''
-      mkdir --parents $out $out/share $boot
-      cp ${cpFlags} dist/install/nix/store/*/* $out/
-      cp ${cpFlags} dist/install/etc $out
-      cp ${cpFlags} dist/install/boot $boot
-    ''
-
-    # Run the postInstall tasks.
-    + ''
-      runHook postInstall
-    '';
-
-  postInstall =
-    # Wrap xencov_split, xenmon and xentrace_format.
-    ''
-      wrapPythonPrograms
-    ''
-
-    # We also need to wrap pygrub, which lies in $out/libexec/xen/bin.
-    + ''
-      wrapPythonProgramsIn "$out/libexec/xen/bin" "$out $pythonPath"
-    ''
-
-    # Fix shebangs in Xen's various scripts.
-    #TODO: Remove any and all usage of `sed` and replace these complicated magic runes with readable code.
-    + ''
-      shopt -s extglob
-      for i in $out/etc/xen/scripts/!(*.sh); do
-        sed --in-place "2s@^@export PATH=$out/bin:${scriptEnvPath}\n@" $i
-      done
-    ''
-
-    + ''
-      ${withTools "installPhase" (name: source: source.installPhase)}
-
-      ${pkg.xen.installPhase or ""}
-    '';
-
-  postFixup =
-    # Fix binaries in $out/libexec/xen/bin.
-    ''
-      addAutoPatchelfSearchPath $out/lib
-      autoPatchelf $out/libexec/xen/bin
-    ''
-    # Flask is particularly hard to disable. Even after
-    # setting the make flags to `n`, it still gets compiled.
-    # If withFlask is disabled, delete the extra binaries.
-    + lib.strings.optionalString (!withFlask) ''
-      rm -f $out/bin/flask-*
-    '';
-
-  passthru = {
-    efi =
-      if withEFI then "boot/xen-${version}.efi" else throw "This Xen was compiled without an EFI binary.";
-    flaskPolicy =
-      if withFlask then
-        "boot/xenpolicy-${version}"
-      else
-        throw "This Xen was compiled without FLASK support.";
-    qemu-system-i386 =
-      if withInternalQEMU then
-        "libexec/xen/bin/qemu-system-i386"
-      else
-        throw "This Xen was compiled without a built-in QEMU.";
-    # This test suite is very simple, as Xen's userspace
-    # utilities require the hypervisor to be booted.
-    tests = {
-      pkg-config = testers.hasPkgConfigModules {
-        package = finalAttrs.finalPackage;
-        moduleNames = [
-          "xencall"
-          "xencontrol"
-          "xendevicemodel"
-          "xenevtchn"
-          "xenforeignmemory"
-          "xengnttab"
-          "xenguest"
-          "xenhypfs"
-          "xenlight"
-          "xenstat"
-          "xenstore"
-          "xentoolcore"
-          "xentoollog"
-          "xenvchan"
-          "xlutil"
-        ];
-      };
-    };
-  };
-
-  meta = {
-    inherit branch;
-    # Short description for Xen.
-    description =
-      "Xen Hypervisor"
-      # The "and related components" addition is automatically hidden if said components aren't being built.
-      + lib.strings.optionalString (prefetchedSources != { }) " and related components"
-      # To alter the description inside the paranthesis, edit ./packages.nix.
-      + lib.strings.optionalString (lib.attrsets.hasAttrByPath [
-        "meta"
-        "description"
-      ] packageDefinition) " (${packageDefinition.meta.description})";
-    # Long description for Xen.
-    longDescription =
-      # Starts with the longDescription from ./packages.nix.
-      (packageDefinition.meta.longDescription or "")
-      + lib.strings.optionalString (!withInternalQEMU) (
-        "\nUse with `qemu_xen_${lib.stringAsChars (x: if x == "." then "_" else x) branch}`"
-        + lib.strings.optionalString latest " or `qemu_xen`"
-        + ".\n"
-      )
-      # Then, if any of the optional with* components are being built, add the "Includes:" string.
-      +
-        lib.strings.optionalString
-          (
-            withInternalQEMU
-            || withInternalSeaBIOS
-            || withInternalOVMF
-            || withInternalIPXE
-            || withEFI
-            || withFlask
-          )
-          (
-            "\nIncludes:"
-            # Originally, this was a call for the complicated withPrefetchedSources. Since there aren't
-            # that many optional components, we just use lib.strings.optionalString, because it's simpler.
-            # Optional components that aren't being built are automatically hidden.
-            + lib.strings.optionalString withEFI "\n* `xen.efi`: Xen's [EFI binary](https://xenbits.xenproject.org/docs/${branch}-testing/misc/efi.html), available on the `boot` output of this package."
-            + lib.strings.optionalString withFlask "\n* `xsm-flask`: The [FLASK Xen Security Module](https://wiki.xenproject.org/wiki/Xen_Security_Modules_:_XSM-FLASK). The `xenpolicy-${version}` file is available on the `boot` output of this package."
-            + lib.strings.optionalString withInternalQEMU "\n* `qemu-xen`: Xen's mirror of [QEMU](https://www.qemu.org/)."
-            + lib.strings.optionalString withInternalSeaBIOS "\n* `seabios-xen`: Xen's mirror of [SeaBIOS](https://www.seabios.org/SeaBIOS)."
-            + lib.strings.optionalString withInternalOVMF "\n* `ovmf-xen`: Xen's mirror of [OVMF](https://github.com/tianocore/tianocore.github.io/wiki/OVMF)."
-            + lib.strings.optionalString withInternalIPXE "\n* `ipxe-xen`: Xen's pinned version of [iPXE](https://ipxe.org/)."
-          )
-      # Finally, we write a notice explaining which vulnerabilities this Xen is NOT vulnerable to.
-      # This will hopefully give users the peace of mind that their Xen is secure, without needing
-      # to search the source code for the XSA patches.
-      + lib.strings.optionalString (writeAdvisoryDescription != [ ]) (
-        "\n\nThis Xen (${version}) has been patched against the following known security vulnerabilities:\n"
-        + lib.strings.removeSuffix "\n" (lib.strings.concatLines writeAdvisoryDescription)
-      );
-    homepage = "https://xenproject.org/";
-    downloadPage = "https://downloads.xenproject.org/release/xen/${version}/";
-    changelog = "https://wiki.xenproject.org/wiki/Xen_Project_${branch}_Release_Notes";
-    license = with lib.licenses; [
-      # Documentation.
-      cc-by-40
-      # Most of Xen is licensed under the GPL v2.0.
-      gpl2Only
-      # Xen Libraries and the `xl` command-line utility.
-      lgpl21Only
-      # Development headers in $dev/include.
-      mit
-    ];
-    maintainers = [ lib.maintainers.sigmasquadron ];
-    mainProgram = "xl";
-    # Evaluates to x86_64-linux.
-    platforms = lib.lists.intersectLists lib.platforms.linux lib.platforms.x86_64;
-    knownVulnerabilities = lib.lists.optionals (lib.strings.versionOlder version "4.16") [
-      "Xen ${version} is no longer supported by the Xen Security Team. See https://xenbits.xenproject.org/docs/unstable/support-matrix.html"
-    ];
-  };
-})
diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
new file mode 100644
index 000000000000..591d4ab945e4
--- /dev/null
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -0,0 +1,690 @@
+versionDefinition:
+{
+  lib,
+  stdenv,
+  autoPatchelfHook,
+  cmake,
+  ninja,
+  pkg-config,
+  testers,
+  which,
+
+  fetchgit,
+  fetchFromGitHub,
+
+  # Xen
+  acpica-tools,
+  bison,
+  bzip2,
+  dev86,
+  e2fsprogs,
+  flex,
+  libnl,
+  libuuid,
+  lzo,
+  ncurses,
+  ocamlPackages,
+  perl,
+  python311Packages,
+  systemdMinimal,
+  xz,
+  yajl,
+  zlib,
+  zstd,
+
+  # Xen Optional
+  withInternalQEMU ? true,
+  pixman,
+  glib,
+
+  withInternalSeaBIOS ? true,
+  withSeaBIOS ? !withInternalSeaBIOS,
+  seabios,
+
+  withInternalOVMF ? true,
+  withOVMF ? !withInternalOVMF,
+  OVMF,
+  nasm,
+
+  withInternalIPXE ? true,
+  withIPXE ? !withInternalIPXE,
+  ipxe,
+
+  withFlask ? false,
+  checkpolicy,
+
+  efiVendor ? "nixos", # Allow downstreams with custom branding to quickly override the EFI Vendor string.
+  withEFI ? true,
+  binutils-unwrapped,
+
+  # Documentation
+  fig2dev,
+  imagemagick,
+  pandoc,
+
+  # Scripts
+  bridge-utils,
+  coreutils,
+  diffutils,
+  gawk,
+  gnugrep,
+  gnused,
+  inetutils,
+  iproute2,
+  iptables,
+  multipath-tools,
+  nbd,
+  openvswitch,
+  util-linux,
+  ...
+}@packageDefinition:
+
+let
+  #TODO: fix paths instead.
+  scriptEnvPath = lib.strings.concatMapStringsSep ":" (x: "${x}/bin") [
+    bridge-utils
+    coreutils
+    diffutils
+    gawk
+    gnugrep
+    gnused
+    inetutils
+    iproute2
+    iptables
+    multipath-tools
+    nbd
+    openvswitch
+    perl
+    util-linux
+    which
+  ];
+
+  inherit (versionDefinition) branch;
+  inherit (versionDefinition) version;
+  inherit (versionDefinition) latest;
+  inherit (versionDefinition) pkg;
+  pname = "xen";
+
+  # Sources needed to build tools and firmwares.
+  prefetchedSources =
+    lib.attrsets.optionalAttrs withInternalQEMU {
+      qemu-xen = {
+        src = fetchgit {
+          url = "https://xenbits.xen.org/git-http/qemu-xen.git";
+          fetchSubmodules = true;
+          inherit (pkg.qemu) rev;
+          inherit (pkg.qemu) hash;
+        };
+        patches = lib.lists.optionals (lib.attrsets.hasAttrByPath [ "patches" ] pkg.qemu) pkg.qemu.patches;
+        postPatch = ''
+          substituteInPlace scripts/tracetool.py \
+            --replace-fail "/usr/bin/env python" "${python311Packages.python}/bin/python"
+        '';
+      };
+    }
+    // lib.attrsets.optionalAttrs withInternalSeaBIOS {
+      "firmware/seabios-dir-remote" = {
+        src = fetchgit {
+          url = "https://xenbits.xen.org/git-http/seabios.git";
+          inherit (pkg.seaBIOS) rev;
+          inherit (pkg.seaBIOS) hash;
+        };
+        patches = lib.lists.optionals (lib.attrsets.hasAttrByPath [
+          "patches"
+        ] pkg.seaBIOS) pkg.seaBIOS.patches;
+      };
+    }
+    // lib.attrsets.optionalAttrs withInternalOVMF {
+      "firmware/ovmf-dir-remote" = {
+        src = fetchgit {
+          url = "https://xenbits.xen.org/git-http/ovmf.git";
+          fetchSubmodules = true;
+          inherit (pkg.ovmf) rev;
+          inherit (pkg.ovmf) hash;
+        };
+        patches = lib.lists.optionals (lib.attrsets.hasAttrByPath [ "patches" ] pkg.ovmf) pkg.ovmf.patches;
+        postPatch = ''
+          substituteInPlace \
+            OvmfPkg/build.sh BaseTools/BinWrappers/PosixLike/{AmlToC,BrotliCompress,build,GenFfs,GenFv,GenFw,GenSec,LzmaCompress,TianoCompress,Trim,VfrCompile} \
+          --replace-fail "/usr/bin/env bash" ${stdenv.shell}
+        '';
+      };
+    }
+    // lib.attrsets.optionalAttrs withInternalIPXE {
+      "firmware/etherboot/ipxe.git" = {
+        src = fetchFromGitHub {
+          owner = "ipxe";
+          repo = "ipxe";
+          inherit (pkg.ipxe) rev;
+          inherit (pkg.ipxe) hash;
+        };
+        patches = lib.lists.optionals (lib.attrsets.hasAttrByPath [ "patches" ] pkg.ipxe) pkg.ipxe.patches;
+      };
+    };
+  withPrefetchedSources =
+    sourcePkg: lib.strings.concatLines (lib.attrsets.mapAttrsToList sourcePkg prefetchedSources);
+
+  # Sometimes patches are sourced through a path, like ./0000-xen.patch.
+  # This would break the patch attribute parser functions, so we normalise
+  # all patches sourced through paths by setting them to a { type = "path"; }
+  # attribute set.
+  # Patches from fetchpatch are already attribute sets.
+  normalisedPatchList = builtins.map (
+    patch:
+    if !builtins.isAttrs patch then
+      if builtins.isPath patch then
+        { type = "path"; }
+      else
+        throw "xen/generic/default.nix: normalisedPatchList attempted to normalise something that is not a Path or an Attribute Set."
+    else
+      patch
+  ) pkg.xen.patches;
+
+  # Simple counter for the number of attrsets (patches) in the patches list after normalisation.
+  numberOfPatches = lib.lists.count (patch: builtins.isAttrs patch) normalisedPatchList;
+
+  # builtins.elemAt's index begins at 0, so we subtract 1 from the number of patches in order to
+  # produce the range that will be used in the following builtin.map calls.
+  availablePatchesToTry = lib.lists.range 0 (numberOfPatches - 1);
+
+  # Takes in an attrByPath input, and outputs the attribute value for each patch in a list.
+  # If a patch does not have a given attribute, returns `null`. Use lib.lists.remove null
+  # to remove these junk values, if necessary.
+  retrievePatchAttributes =
+    attributeName:
+    builtins.map (
+      x: lib.attrsets.attrByPath attributeName null (builtins.elemAt normalisedPatchList x)
+    ) availablePatchesToTry;
+
+  # Produces a list of newline-separated strings that lists the vulnerabilities this
+  # Xen is NOT affected by, due to the applied Xen Security Advisory patches. This is
+  # then used in meta.longDescription, to let users know their Xen is patched against
+  # known vulnerabilities, as the package version isn't always the best indicator.
+  #
+  # Produces something like this: (one string for each XSA)
+  #  * [Xen Security Advisory #1](https://xenbits.xenproject.org/xsa/advisory-1.html): **Title for XSA.**
+  #  >Description of issue in XSA
+  #Extra lines
+  #are not indented,
+  #but markdown should be
+  #fine with it.
+  #  Fixes:
+  #  * [CVE-1999-00001](https://www.cve.org/CVERecord?id=CVE-1999-00001)
+  #  * [CVE-1999-00002](https://www.cve.org/CVERecord?id=CVE-1999-00002)
+  #  * [CVE-1999-00003](https://www.cve.org/CVERecord?id=CVE-1999-00003)
+  writeAdvisoryDescription =
+    if (lib.lists.remove null (retrievePatchAttributes [ "xsa" ]) != [ ]) then
+      lib.lists.zipListsWith (a: b: a + b)
+        (lib.lists.zipListsWith (a: b: a + "**" + b + ".**\n  >")
+          (lib.lists.zipListsWith (a: b: "* [Xen Security Advisory #" + a + "](" + b + "): ")
+            (lib.lists.remove null (retrievePatchAttributes [ "xsa" ]))
+            (
+              lib.lists.remove null (retrievePatchAttributes [
+                "meta"
+                "homepage"
+              ])
+            )
+          )
+          (
+            lib.lists.remove null (retrievePatchAttributes [
+              "meta"
+              "description"
+            ])
+          )
+        )
+        (
+          lib.lists.remove null (retrievePatchAttributes [
+            "meta"
+            "longDescription"
+          ])
+        )
+    else
+      [ ];
+
+  withTools =
+    attr: file:
+    withPrefetchedSources (
+      name: source:
+      lib.strings.optionalString (builtins.hasAttr attr source) ''
+        echo "processing ${name}"
+        __do() {
+          cd "tools/${name}"
+          ${file name source}
+        }
+        ( __do )
+      ''
+    );
+
+  # Originally, there were two versions of binutils being used: the standard one and
+  # this patched one. Unfortunately, that required patches to the Xen Makefiles, and
+  # quickly became too complex to maintain. The new solution is to simply build this
+  # efi-binutils derivation and use it for the whole build process, except if
+  # enableEFI is disabled; it'll then use `binutils`.
+  efiBinutils = binutils-unwrapped.overrideAttrs (oldAttrs: {
+    name = "efi-binutils";
+    configureFlags = oldAttrs.configureFlags ++ [ "--enable-targets=x86_64-pep" ];
+    doInstallCheck = false; # We get a spurious failure otherwise, due to a host/target mismatch.
+  });
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname;
+  inherit version;
+
+  outputs = [
+    "out" # TODO: Split $out in $bin for binaries and $lib for libraries.
+    "man" # Manual pages for Xen userspace utilities.
+    "doc" # The full Xen documentation in HTML format.
+    "dev" # Development headers.
+    "boot" # xen.gz kernel, policy file if Flask is enabled, xen.efi if EFI is enabled.
+  ];
+
+  # Main Xen source.
+  src = fetchgit {
+    url = "https://xenbits.xen.org/git-http/xen.git";
+    inherit (pkg.xen) rev;
+    inherit (pkg.xen) hash;
+  };
+
+  # Gets the patches from the pkg.xen.patches attribute from the versioned files.
+  patches = lib.lists.optionals (lib.attrsets.hasAttrByPath [ "patches" ] pkg.xen) pkg.xen.patches;
+
+  nativeBuildInputs =
+    [
+      autoPatchelfHook
+      bison
+      cmake
+      fig2dev
+      imagemagick # Causes build failures in Hydra related to fig generation if not included.
+      flex
+      pandoc
+      pkg-config
+    ]
+    ++ lib.lists.optionals withInternalQEMU [
+      ninja
+      python311Packages.sphinx
+    ];
+  buildInputs =
+    [
+      # Xen
+      acpica-tools
+      bzip2
+      dev86
+      e2fsprogs.dev
+      libnl
+      libuuid
+      lzo
+      ncurses
+      perl
+      python311Packages.python
+      xz
+      yajl
+      zlib
+      zstd
+
+      # oxenstored
+      ocamlPackages.findlib
+      ocamlPackages.ocaml
+      systemdMinimal
+
+      # Python Fixes
+      python311Packages.wrapPython
+    ]
+    ++ lib.lists.optionals withInternalQEMU [
+      glib
+      pixman
+    ]
+    ++ lib.lists.optional withInternalOVMF nasm
+    ++ lib.lists.optional withFlask checkpolicy;
+
+  configureFlags =
+    [ "--enable-systemd" ]
+    ++ lib.lists.optional (!withInternalQEMU) "--with-system-qemu"
+
+    ++ lib.lists.optional withSeaBIOS "--with-system-seabios=${seabios}/share/seabios"
+    ++ lib.lists.optional (!withInternalSeaBIOS && !withSeaBIOS) "--disable-seabios"
+
+    ++ lib.lists.optional withOVMF "--with-system-ovmf=${OVMF.firmware}"
+    ++ lib.lists.optional withInternalOVMF "--enable-ovmf"
+
+    ++ lib.lists.optional withIPXE "--with-system-ipxe=${ipxe}"
+    ++ lib.lists.optional withInternalIPXE "--enable-ipxe";
+
+  makeFlags =
+    [
+      "PREFIX=$(out)"
+      "CONFIG_DIR=/etc"
+      "XEN_EXTFILES_URL=\\$(XEN_ROOT)/xen_ext_files"
+      "XEN_SCRIPT_DIR=$(CONFIG_DIR)/xen/scripts"
+      "BASH_COMPLETION_DIR=$(PREFIX)/share/bash-completion/completions"
+    ]
+    ++ lib.lists.optionals withEFI [
+      "EFI_VENDOR=${efiVendor}"
+      "INSTALL_EFI_STRIP=1"
+      "LD=${efiBinutils}/bin/ld" # See the comment in the efiBinutils definition above.
+    ]
+    # These flags set the CONFIG_* options in /boot/xen.config
+    # and define if the default policy file is built. However,
+    # the Flask binaries always get compiled by default.
+    ++ lib.lists.optionals withFlask [
+      "XSM_ENABLE=y"
+      "FLASK_ENABLE=y"
+    ]
+    ++ (pkg.xen.makeFlags or [ ]);
+
+  buildFlags = [
+    "xen" # Build the Xen Hypervisor.
+    "tools" # Build the userspace tools, such as `xl`.
+    "docs" # Build the Xen Documentation
+    # TODO: Enable the Stubdomains target. This requires another pre-fetched source: mini-os. Currently, Xen appears to build a limited version of stubdomains which does not include mini-os.
+    # "stubdom"
+  ];
+
+  enableParallelBuilding = true;
+
+  env.NIX_CFLAGS_COMPILE = builtins.toString (
+    [
+      "-Wno-error=maybe-uninitialized"
+      "-Wno-error=array-bounds"
+    ]
+    ++ lib.lists.optionals withInternalOVMF [
+      "-Wno-error=format-security"
+      "-Wno-error=use-after-free"
+      "-Wno-error=vla-parameter"
+      "-Wno-error=dangling-pointer"
+      "-Wno-error=stringop-overflow"
+    ]
+  );
+
+  dontUseCmakeConfigure = true;
+  dontUseNinjaBuild = withInternalQEMU;
+
+  prePatch =
+    # Xen's stubdoms, tools and firmwares need various sources that
+    # are usually fetched at build time using wget and git. We can't
+    # have that, so we pre-fetch them in the versioned Nix expressions,
+    # and produce fake wget and git executables for debugging purposes.
+    #
+    # We also produce a fake hostname executable to prevent spurious
+    # command-not-found errors during compilation.
+    #
+    # The snippet below produces executables that simply print in stdout
+    # what they were supposed to fetch, and exit gracefully.
+    ''
+      mkdir fake-bin
+
+      cat > fake-bin/wget << EOF
+      #!${stdenv.shell} -e
+      echo ===== FAKE WGET: Not fetching \$*
+      [ -e \$3 ]
+      EOF
+
+      cat > fake-bin/git << EOF
+      #!${stdenv.shell}
+      echo ===== FAKE GIT: Not cloning \$*
+      [ -e \$3 ]
+      EOF
+
+      cat > fake-bin/hostname << EOF
+      #!${stdenv.shell}
+      echo ${efiVendor}
+      [ -e \$3 ]
+      EOF
+
+      chmod +x fake-bin/*
+      export PATH=$PATH:$PWD/fake-bin
+    ''
+
+    # Remove in-tree QEMU sources, as we either pre-fetch them through
+    # the versioned Nix expressions if withInternalQEMU is true, or we
+    # don't build QEMU at all if withInternalQEMU is false.
+    + ''
+      rm --recursive --force tools/qemu-xen tools/qemu-xen-traditional
+    ''
+
+    # The following expression moves the sources we fetched in the
+    # versioned Nix expressions to their correct locations inside
+    # the Xen source tree.
+    + ''
+      ${withPrefetchedSources (
+        name: source: ''
+          echo "Copying pre-fetched source: ${source.src} -> tools/${name}"
+          cp --recursive ${source.src} tools/${name}
+          chmod --recursive +w tools/${name}
+        ''
+      )}
+    '';
+
+  postPatch =
+    # The following patch forces Xen to install xen.efi on $out/boot
+    # instead of $out/boot/efi/efi/nixos, as the latter directory
+    # would otherwise need to be created manually. This also creates
+    # a more consistent output for downstreams who override the
+    # efiVendor attribute above.
+    ''
+      substituteInPlace xen/Makefile \
+        --replace-fail "\$(D)\$(EFI_MOUNTPOINT)/efi/\$(EFI_VENDOR)/\$(T)-\$(XEN_FULLVERSION).efi" \
+                  "\$(D)\$(BOOT_DIR)/\$(T)-\$(XEN_FULLVERSION).efi"
+    ''
+
+    # The following patch fixes the call to /bin/mkdir on the
+    # launch_xenstore.sh helper script.
+    + ''
+      substituteInPlace tools/hotplug/Linux/launch-xenstore.in \
+        --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir"
+    ''
+
+    # The following expression fixes the paths called by Xen's systemd
+    # units, so we can use them in the NixOS module.
+    + ''
+      substituteInPlace \
+        tools/hotplug/Linux/systemd/{xen-init-dom0,xen-qemu-dom0-disk-backend,xenconsoled,xendomains,xenstored}.service.in \
+        --replace-fail /bin/grep ${gnugrep}/bin/grep
+      substituteInPlace \
+       tools/hotplug/Linux/systemd/{xen-qemu-dom0-disk-backend,xenconsoled}.service.in \
+        --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir"
+    ''
+
+    # The following expression applies the patches defined on each
+    # prefetchedSources attribute.
+    + ''
+      ${withTools "patches" (
+        name: source: ''
+          ${lib.strings.concatMapStringsSep "\n" (patch: ''
+            echo "Patching with ${patch}"
+            patch --strip 1 < ${patch}
+          '') source.patches}
+        ''
+      )}
+
+           ${withTools "postPatch" (name: source: source.postPatch)}
+
+           ${pkg.xen.postPatch or ""}
+    '';
+
+  preBuild = lib.lists.optionals (lib.attrsets.hasAttrByPath [ "preBuild" ] pkg.xen) pkg.xen.preBuild;
+
+  postBuild = ''
+    ${withTools "buildPhase" (name: source: source.buildPhase)}
+
+    ${pkg.xen.postBuild or ""}
+  '';
+
+  installPhase =
+    let
+      cpFlags = builtins.toString [
+        "--preserve=mode,ownership,timestamps,link"
+        "--recursive"
+        "--verbose"
+        "--no-dereference"
+      ];
+    in
+    # Run the preInstall tasks.
+    ''
+      runHook preInstall
+    ''
+
+    # Create $out directories and copy build output.
+    + ''
+      mkdir --parents $out $out/share $boot
+      cp ${cpFlags} dist/install/nix/store/*/* $out/
+      cp ${cpFlags} dist/install/etc $out
+      cp ${cpFlags} dist/install/boot $boot
+    ''
+
+    # Run the postInstall tasks.
+    + ''
+      runHook postInstall
+    '';
+
+  postInstall =
+    # Wrap xencov_split, xenmon and xentrace_format.
+    ''
+      wrapPythonPrograms
+    ''
+
+    # We also need to wrap pygrub, which lies in $out/libexec/xen/bin.
+    + ''
+      wrapPythonProgramsIn "$out/libexec/xen/bin" "$out $pythonPath"
+    ''
+
+    # Fix shebangs in Xen's various scripts.
+    #TODO: Remove any and all usage of `sed` and replace these complicated magic runes with readable code.
+    + ''
+      shopt -s extglob
+      for i in $out/etc/xen/scripts/!(*.sh); do
+        sed --in-place "2s@^@export PATH=$out/bin:${scriptEnvPath}\n@" $i
+      done
+    ''
+
+    + ''
+      ${withTools "installPhase" (name: source: source.installPhase)}
+
+      ${pkg.xen.installPhase or ""}
+    '';
+
+  postFixup =
+    # Fix binaries in $out/libexec/xen/bin.
+    ''
+      addAutoPatchelfSearchPath $out/lib
+      autoPatchelf $out/libexec/xen/bin
+    ''
+    # Flask is particularly hard to disable. Even after
+    # setting the make flags to `n`, it still gets compiled.
+    # If withFlask is disabled, delete the extra binaries.
+    + lib.strings.optionalString (!withFlask) ''
+      rm -f $out/bin/flask-*
+    '';
+
+  passthru = {
+    efi =
+      if withEFI then "boot/xen-${version}.efi" else throw "This Xen was compiled without an EFI binary.";
+    flaskPolicy =
+      if withFlask then
+        "boot/xenpolicy-${version}"
+      else
+        throw "This Xen was compiled without FLASK support.";
+    qemu-system-i386 =
+      if withInternalQEMU then
+        "libexec/xen/bin/qemu-system-i386"
+      else
+        throw "This Xen was compiled without a built-in QEMU.";
+    # This test suite is very simple, as Xen's userspace
+    # utilities require the hypervisor to be booted.
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+        moduleNames = [
+          "xencall"
+          "xencontrol"
+          "xendevicemodel"
+          "xenevtchn"
+          "xenforeignmemory"
+          "xengnttab"
+          "xenguest"
+          "xenhypfs"
+          "xenlight"
+          "xenstat"
+          "xenstore"
+          "xentoolcore"
+          "xentoollog"
+          "xenvchan"
+          "xlutil"
+        ];
+      };
+    };
+  };
+
+  meta = {
+    inherit branch;
+    # Short description for Xen.
+    description =
+      "Xen Hypervisor"
+      # The "and related components" addition is automatically hidden if said components aren't being built.
+      + lib.strings.optionalString (prefetchedSources != { }) " and related components"
+      # To alter the description inside the paranthesis, edit ./packages.nix.
+      + lib.strings.optionalString (lib.attrsets.hasAttrByPath [
+        "meta"
+        "description"
+      ] packageDefinition) " (${packageDefinition.meta.description})";
+    # Long description for Xen.
+    longDescription =
+      # Starts with the longDescription from ./packages.nix.
+      (packageDefinition.meta.longDescription or "")
+      + lib.strings.optionalString (!withInternalQEMU) (
+        "\nUse with `qemu_xen_${lib.strings.stringAsChars (x: if x == "." then "_" else x) branch}`"
+        + lib.strings.optionalString latest " or `qemu_xen`"
+        + ".\n"
+      )
+      # Then, if any of the optional with* components are being built, add the "Includes:" string.
+      +
+        lib.strings.optionalString
+          (
+            withInternalQEMU
+            || withInternalSeaBIOS
+            || withInternalOVMF
+            || withInternalIPXE
+            || withEFI
+            || withFlask
+          )
+          (
+            "\nIncludes:"
+            # Originally, this was a call for the complicated withPrefetchedSources. Since there aren't
+            # that many optional components, we just use lib.strings.optionalString, because it's simpler.
+            # Optional components that aren't being built are automatically hidden.
+            + lib.strings.optionalString withEFI "\n* `xen.efi`: Xen's [EFI binary](https://xenbits.xenproject.org/docs/${branch}-testing/misc/efi.html), available on the `boot` output of this package."
+            + lib.strings.optionalString withFlask "\n* `xsm-flask`: The [FLASK Xen Security Module](https://wiki.xenproject.org/wiki/Xen_Security_Modules_:_XSM-FLASK). The `xenpolicy-${version}` file is available on the `boot` output of this package."
+            + lib.strings.optionalString withInternalQEMU "\n* `qemu-xen`: Xen's mirror of [QEMU](https://www.qemu.org/)."
+            + lib.strings.optionalString withInternalSeaBIOS "\n* `seabios-xen`: Xen's mirror of [SeaBIOS](https://www.seabios.org/SeaBIOS)."
+            + lib.strings.optionalString withInternalOVMF "\n* `ovmf-xen`: Xen's mirror of [OVMF](https://github.com/tianocore/tianocore.github.io/wiki/OVMF)."
+            + lib.strings.optionalString withInternalIPXE "\n* `ipxe-xen`: Xen's pinned version of [iPXE](https://ipxe.org/)."
+          )
+      # Finally, we write a notice explaining which vulnerabilities this Xen is NOT vulnerable to.
+      # This will hopefully give users the peace of mind that their Xen is secure, without needing
+      # to search the source code for the XSA patches.
+      + lib.strings.optionalString (writeAdvisoryDescription != [ ]) (
+        "\n\nThis Xen (${version}) has been patched against the following known security vulnerabilities:\n"
+        + lib.strings.removeSuffix "\n" (lib.strings.concatLines writeAdvisoryDescription)
+      );
+    homepage = "https://xenproject.org/";
+    downloadPage = "https://downloads.xenproject.org/release/xen/${version}/";
+    changelog = "https://wiki.xenproject.org/wiki/Xen_Project_${branch}_Release_Notes";
+    license = with lib.licenses; [
+      # Documentation.
+      cc-by-40
+      # Most of Xen is licensed under the GPL v2.0.
+      gpl2Only
+      # Xen Libraries and the `xl` command-line utility.
+      lgpl21Only
+      # Development headers in $dev/include.
+      mit
+    ];
+    maintainers = [ lib.maintainers.sigmasquadron ];
+    mainProgram = "xl";
+    # Evaluates to x86_64-linux.
+    platforms = lib.lists.intersectLists lib.platforms.linux lib.platforms.x86_64;
+    knownVulnerabilities = lib.lists.optionals (lib.strings.versionOlder version "4.16") [
+      "Xen ${version} is no longer supported by the Xen Security Team. See https://xenbits.xenproject.org/docs/unstable/support-matrix.html"
+    ];
+  };
+})
diff --git a/pkgs/applications/virtualization/xen/generic/patches.nix b/pkgs/applications/virtualization/xen/generic/patches.nix
new file mode 100644
index 000000000000..33b4cdf8035e
--- /dev/null
+++ b/pkgs/applications/virtualization/xen/generic/patches.nix
@@ -0,0 +1,152 @@
+# Patching Xen? Check the XSAs at https://xenbits.xen.org/xsa/
+# and try applying all the ones we haven't gotten around to
+# yet, if any are necessary. Patches from other downstreams
+# are also welcome if they fix important issues with vanilla Xen.
+
+{ lib, fetchpatch }:
+
+let
+  xsaPatch =
+    {
+      id,
+      title,
+      description,
+      type ? "xsa",
+      hash ? "",
+      cve ? null,
+    }:
+    (fetchpatch {
+      name =
+        "XSA-" + id + lib.strings.optionalString (cve != null) ("-" + builtins.concatStringsSep "+" cve);
+      url = "https://xenbits.xen.org/xsa/xsa${id}.patch";
+      inherit hash;
+      passthru = {
+        xsa = id;
+        inherit type;
+      };
+      meta = {
+        description = title;
+        longDescription =
+          description
+          + "\n"
+          + (
+            if (cve == null) then
+              # Why the two spaces preceding these CVE messages?
+              # This is parsed by writeAdvisoryDescription in generic.nix,
+              # and doing this was easier than messing with lib.strings even more.
+              "  _No CVE was assigned to this XSA._"
+            else
+              "  Fixes:${
+                  lib.strings.concatMapStrings (
+                    x: "\n  * [" + x + "](https://www.cve.org/CVERecord?id=" + x + ")"
+                  ) cve
+                }"
+          );
+        homepage = "https://xenbits.xenproject.org/xsa/advisory-${id}.html";
+      };
+    });
+  qubesPatch =
+    {
+      name,
+      tag,
+      type ? "qubes",
+      hash ? "",
+    }:
+    (fetchpatch {
+      inherit name;
+      url = "https://raw.githubusercontent.com/QubesOS/qubes-vmm-xen/v${tag}/${name}.patch";
+      inherit hash;
+      passthru.type = type;
+    });
+in
+{
+  # Example patches:
+  #
+  # "XSA_100" = xsaPatch {
+  #   id = "100";
+  #   title = "Verbatim Title of XSA";
+  #   description = ''
+  #     Verbatim description of XSA.
+  #   '';
+  #   cve = [ "CVE-1999-0001" "CVE-1999-0002" ]; # Not all XSAs have CVEs. This attribute is optional.
+  #   hash = "sha256-0000000000000000000000000000000000000000000000000000";
+  # };
+  #
+  # "QUBES_libxl-fix-all-issues" = qubesPatch {
+  #   name = "1000-libxl-fix-all-issues";
+  #   tag = "4.20.0-1";
+  #   hash = "sha256-0000000000000000000000000000000000000000000000000000";
+  # };
+
+  # Build reproducibility patches for Xen.
+  # Qubes OS has not updated them to later versions of Xen yet,
+  # but they appear to work on Xen 4.17.4 - 4.19.0.
+  QUBES_REPRODUCIBLE_BUILDS = [
+    (qubesPatch {
+      name = "1100-Define-build-dates-time-based-on-SOURCE_DATE_EPOCH";
+      tag = "4.17.4-5";
+      hash = "sha256-OwKA9oPTwhRcSmiOb+PxzifbO/IG8IHWlvddFh/nP6s=";
+    })
+    (qubesPatch {
+      name = "1101-docs-rename-DATE-to-PANDOC_REL_DATE-and-allow-to-spe";
+      tag = "4.17.4-5";
+      hash = "sha256-BUtYt0mM3bURVaGv4oDznzxx1Wo4sfOpGV5GB8qc5Ns=";
+    })
+    (qubesPatch {
+      name = "1102-docs-xen-headers-use-alphabetical-sorting-for-incont";
+      tag = "4.17.4-5";
+      hash = "sha256-mQUp2w9lUb7KDq5MuPQjs6y7iuMDeXoZjDjlXfa5z44=";
+    })
+  ];
+
+  # Xen Security Advisory #458: (4.16.6 - 4.19-rc3)
+  "XSA_458" = xsaPatch {
+    id = "458";
+    title = "Double unlock in x86 guest IRQ handling";
+    description = ''
+      An optional feature of PCI MSI called "Multiple Message" allows a device
+      to use multiple consecutive interrupt vectors.  Unlike for MSI-X, the
+      setting up of these consecutive vectors needs to happen all in one go.
+      In this handling an error path could be taken in different situations,
+      with or without a particular lock held. This error path wrongly releases
+      the lock even when it is not currently held.
+    '';
+    cve = [ "CVE-2024-31143" ];
+    hash = "sha256-yHI9Sp/7Ed40iIYQ/HOOIULlfzAzL0c0MGqdF+GR+AQ=";
+  };
+  # Xen Security Advisory #460: (4.16.6 - 4.19.0)
+  "XSA_460" = xsaPatch {
+    id = "460";
+    title = "Error handling in x86 IOMMU identity mapping";
+    description = ''
+      Certain PCI devices in a system might be assigned Reserved Memory
+      Regions (specified via Reserved Memory Region Reporting, "RMRR") for
+      Intel VT-d or Unity Mapping ranges for AMD-Vi.  These are typically used
+      for platform tasks such as legacy USB emulation.
+      Since the precise purpose of these regions is unknown, once a device
+      associated with such a region is active, the mappings of these regions
+      need to remain continuouly accessible by the device.  In the logic
+      establishing these mappings, error handling was flawed, resulting in
+      such mappings to potentially remain in place when they should have been
+      removed again.  Respective guests would then gain access to memory
+      regions which they aren't supposed to have access to.
+    '';
+    cve = [ "CVE-2024-31145" ];
+    hash = "sha256-3q4nAP2xGEptX6BIpSlALOt2r0kjj1up5pF3xCFp+l0=";
+  };
+  # Xen Security Advisory #461: (4.16.6 - 4.19.0)
+  "XSA_461" = xsaPatch {
+    id = "461";
+    title = "PCI device pass-through with shared resources";
+    description = ''
+      When multiple devices share resources and one of them is to be passed
+      through to a guest, security of the entire system and of respective
+      guests individually cannot really be guaranteed without knowing
+      internals of any of the involved guests.  Therefore such a configuration
+      cannot really be security-supported, yet making that explicit was so far
+      missing.
+    '';
+    cve = [ "CVE-2024-31146" ];
+    hash = "sha256-JQWoqf47hy9WXNkVC/LgmjUhkxN0SBF6w8PF4aFZxhM=";
+  };
+}
diff --git a/pkgs/applications/virtualization/xen/patches.nix b/pkgs/applications/virtualization/xen/patches.nix
deleted file mode 100644
index 33b4cdf8035e..000000000000
--- a/pkgs/applications/virtualization/xen/patches.nix
+++ /dev/null
@@ -1,152 +0,0 @@
-# Patching Xen? Check the XSAs at https://xenbits.xen.org/xsa/
-# and try applying all the ones we haven't gotten around to
-# yet, if any are necessary. Patches from other downstreams
-# are also welcome if they fix important issues with vanilla Xen.
-
-{ lib, fetchpatch }:
-
-let
-  xsaPatch =
-    {
-      id,
-      title,
-      description,
-      type ? "xsa",
-      hash ? "",
-      cve ? null,
-    }:
-    (fetchpatch {
-      name =
-        "XSA-" + id + lib.strings.optionalString (cve != null) ("-" + builtins.concatStringsSep "+" cve);
-      url = "https://xenbits.xen.org/xsa/xsa${id}.patch";
-      inherit hash;
-      passthru = {
-        xsa = id;
-        inherit type;
-      };
-      meta = {
-        description = title;
-        longDescription =
-          description
-          + "\n"
-          + (
-            if (cve == null) then
-              # Why the two spaces preceding these CVE messages?
-              # This is parsed by writeAdvisoryDescription in generic.nix,
-              # and doing this was easier than messing with lib.strings even more.
-              "  _No CVE was assigned to this XSA._"
-            else
-              "  Fixes:${
-                  lib.strings.concatMapStrings (
-                    x: "\n  * [" + x + "](https://www.cve.org/CVERecord?id=" + x + ")"
-                  ) cve
-                }"
-          );
-        homepage = "https://xenbits.xenproject.org/xsa/advisory-${id}.html";
-      };
-    });
-  qubesPatch =
-    {
-      name,
-      tag,
-      type ? "qubes",
-      hash ? "",
-    }:
-    (fetchpatch {
-      inherit name;
-      url = "https://raw.githubusercontent.com/QubesOS/qubes-vmm-xen/v${tag}/${name}.patch";
-      inherit hash;
-      passthru.type = type;
-    });
-in
-{
-  # Example patches:
-  #
-  # "XSA_100" = xsaPatch {
-  #   id = "100";
-  #   title = "Verbatim Title of XSA";
-  #   description = ''
-  #     Verbatim description of XSA.
-  #   '';
-  #   cve = [ "CVE-1999-0001" "CVE-1999-0002" ]; # Not all XSAs have CVEs. This attribute is optional.
-  #   hash = "sha256-0000000000000000000000000000000000000000000000000000";
-  # };
-  #
-  # "QUBES_libxl-fix-all-issues" = qubesPatch {
-  #   name = "1000-libxl-fix-all-issues";
-  #   tag = "4.20.0-1";
-  #   hash = "sha256-0000000000000000000000000000000000000000000000000000";
-  # };
-
-  # Build reproducibility patches for Xen.
-  # Qubes OS has not updated them to later versions of Xen yet,
-  # but they appear to work on Xen 4.17.4 - 4.19.0.
-  QUBES_REPRODUCIBLE_BUILDS = [
-    (qubesPatch {
-      name = "1100-Define-build-dates-time-based-on-SOURCE_DATE_EPOCH";
-      tag = "4.17.4-5";
-      hash = "sha256-OwKA9oPTwhRcSmiOb+PxzifbO/IG8IHWlvddFh/nP6s=";
-    })
-    (qubesPatch {
-      name = "1101-docs-rename-DATE-to-PANDOC_REL_DATE-and-allow-to-spe";
-      tag = "4.17.4-5";
-      hash = "sha256-BUtYt0mM3bURVaGv4oDznzxx1Wo4sfOpGV5GB8qc5Ns=";
-    })
-    (qubesPatch {
-      name = "1102-docs-xen-headers-use-alphabetical-sorting-for-incont";
-      tag = "4.17.4-5";
-      hash = "sha256-mQUp2w9lUb7KDq5MuPQjs6y7iuMDeXoZjDjlXfa5z44=";
-    })
-  ];
-
-  # Xen Security Advisory #458: (4.16.6 - 4.19-rc3)
-  "XSA_458" = xsaPatch {
-    id = "458";
-    title = "Double unlock in x86 guest IRQ handling";
-    description = ''
-      An optional feature of PCI MSI called "Multiple Message" allows a device
-      to use multiple consecutive interrupt vectors.  Unlike for MSI-X, the
-      setting up of these consecutive vectors needs to happen all in one go.
-      In this handling an error path could be taken in different situations,
-      with or without a particular lock held. This error path wrongly releases
-      the lock even when it is not currently held.
-    '';
-    cve = [ "CVE-2024-31143" ];
-    hash = "sha256-yHI9Sp/7Ed40iIYQ/HOOIULlfzAzL0c0MGqdF+GR+AQ=";
-  };
-  # Xen Security Advisory #460: (4.16.6 - 4.19.0)
-  "XSA_460" = xsaPatch {
-    id = "460";
-    title = "Error handling in x86 IOMMU identity mapping";
-    description = ''
-      Certain PCI devices in a system might be assigned Reserved Memory
-      Regions (specified via Reserved Memory Region Reporting, "RMRR") for
-      Intel VT-d or Unity Mapping ranges for AMD-Vi.  These are typically used
-      for platform tasks such as legacy USB emulation.
-      Since the precise purpose of these regions is unknown, once a device
-      associated with such a region is active, the mappings of these regions
-      need to remain continuouly accessible by the device.  In the logic
-      establishing these mappings, error handling was flawed, resulting in
-      such mappings to potentially remain in place when they should have been
-      removed again.  Respective guests would then gain access to memory
-      regions which they aren't supposed to have access to.
-    '';
-    cve = [ "CVE-2024-31145" ];
-    hash = "sha256-3q4nAP2xGEptX6BIpSlALOt2r0kjj1up5pF3xCFp+l0=";
-  };
-  # Xen Security Advisory #461: (4.16.6 - 4.19.0)
-  "XSA_461" = xsaPatch {
-    id = "461";
-    title = "PCI device pass-through with shared resources";
-    description = ''
-      When multiple devices share resources and one of them is to be passed
-      through to a guest, security of the entire system and of respective
-      guests individually cannot really be guaranteed without knowing
-      internals of any of the involved guests.  Therefore such a configuration
-      cannot really be security-supported, yet making that explicit was so far
-      missing.
-    '';
-    cve = [ "CVE-2024-31146" ];
-    hash = "sha256-JQWoqf47hy9WXNkVC/LgmjUhkxN0SBF6w8PF4aFZxhM=";
-  };
-}
diff --git a/pkgs/applications/virtualization/xen/update.sh b/pkgs/applications/virtualization/xen/update.sh
index 0b0c7516fa83..f5034d11c0af 100755
--- a/pkgs/applications/virtualization/xen/update.sh
+++ b/pkgs/applications/virtualization/xen/update.sh
@@ -32,7 +32,7 @@ latestVersion=$(echo "$versionList" | tr ' ' '\n' | tail --lines=1)
 branchList=($(echo "$versionList" | tr ' ' '\n' | sed s/\.[0-9]*$//g | awk '!seen[$0]++'))
 
 # Figure out which versions we're actually going to install.
-minSupportedBranch="$(grep "    knownVulnerabilities = lib.lists.optionals (lib.strings.versionOlder version " "$xenPath"/generic.nix | sed s/'    knownVulnerabilities = lib.lists.optionals (lib.strings.versionOlder version "'//g | sed s/'") \['//g)"
+minSupportedBranch="$(grep "    knownVulnerabilities = lib.lists.optionals (lib.strings.versionOlder version " "$xenPath"/generic/default.nix | sed s/'    knownVulnerabilities = lib.lists.optionals (lib.strings.versionOlder version "'//g | sed s/'") \['//g)"
 supportedBranches=($(for version in "${branchList[@]}"; do if [ "$(printf '%s\n' "$minSupportedBranch" "$version" | sort -V | head -n1)" = "$minSupportedBranch" ]; then echo "$version"; fi; done))
 supportedVersions=($(for version in "${supportedBranches[@]}"; do echo "$versionList" | tr ' ' '\n' | grep "$version" | tail --lines=1; done))
 
@@ -139,7 +139,7 @@ for version in "${supportedVersions[@]}"; do
 }@genericDefinition:
 
 let
-  upstreamPatches = import ../patches.nix {
+  upstreamPatches = import ../generic/patches.nix {
     inherit lib;
     inherit fetchpatch;
   };
@@ -149,7 +149,7 @@ let
   ];
 in
 
-callPackage (import ../generic.nix {
+callPackage (import ../generic/default.nix {
   branch = "$branch";
   version = "$version";
   latest = $latest;
