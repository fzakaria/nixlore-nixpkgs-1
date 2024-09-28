From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] xen: move to by-name
Date: Sat, 28 Sep 2024 22:16:35 +0000
Message-ID: <345192.patch.8cf52f2c033c@nixpkgs.nixlore.dev>
In-Reply-To: <345192@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192/commits/8cf52f2c033c69cd05de7fd23cb6b5d89813911f
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
Co-authored-by: Yaroslav Bolyukin <iam@lach.pw>
Co-authored-by: Emily <vcs@emily.moe>
---
 .../virtualization/xen/4.18/default.nix       |  56 -------
 .../virtualization/xen/4.19/default.nix       |  58 -------
 .../applications/virtualization/xen/README.md | 158 ------------------
 .../virtualization/xen/packages.nix           |  71 --------
 pkgs/by-name/xe/xen/README.md                 | 133 +++++++++++++++
 pkgs/by-name/xe/xen/package.nix               |  11 ++
 pkgs/top-level/all-packages.nix               |   9 +-
 7 files changed, 146 insertions(+), 350 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/xen/4.18/default.nix
 delete mode 100644 pkgs/applications/virtualization/xen/4.19/default.nix
 delete mode 100644 pkgs/applications/virtualization/xen/README.md
 delete mode 100644 pkgs/applications/virtualization/xen/packages.nix
 create mode 100644 pkgs/by-name/xe/xen/README.md
 create mode 100644 pkgs/by-name/xe/xen/package.nix

diff --git a/pkgs/applications/virtualization/xen/4.18/default.nix b/pkgs/applications/virtualization/xen/4.18/default.nix
deleted file mode 100644
index 21d6de13f1b0..000000000000
--- a/pkgs/applications/virtualization/xen/4.18/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  fetchpatch,
-  callPackage,
-  ocaml-ng,
-  ...
-}@genericDefinition:
-
-let
-  upstreamPatches = import ../generic/patches.nix {
-    inherit lib;
-    inherit fetchpatch;
-  };
-
-  upstreamPatchList = lib.lists.flatten (
-    with upstreamPatches;
-    [
-      QUBES_REPRODUCIBLE_BUILDS
-      XSA_462
-    ]
-  );
-in
-
-callPackage (import ../generic/default.nix {
-  pname = "xen";
-  branch = "4.18";
-  version = "4.18.3";
-  latest = false;
-  pkg = {
-    xen = {
-      rev = "bd51e573a730efc569646379cd59ccba967cde97";
-      hash = "sha256-OFiFdpPCXR+sWjzFHCORtY4DkWyggvxkcsGdgEyO1ts=";
-      patches = [ ] ++ upstreamPatchList;
-    };
-    qemu = {
-      rev = "0df9387c8983e1b1e72d8c574356f572342c03e6";
-      hash = "sha256-BX+LXfNzwdUMALwwI1ZDW12dJ357oynjnrboLHREDGQ=";
-      patches = [ ];
-    };
-    seaBIOS = {
-      rev = "ea1b7a0733906b8425d948ae94fba63c32b1d425";
-      hash = "sha256-J2FuT+FXn9YoFLSfxDOxyKZvKrys59a6bP1eYvEXVNU=";
-      patches = [ ];
-    };
-    ovmf = {
-      rev = "ba91d0292e593df8528b66f99c1b0b14fadc8e16";
-      hash = "sha256-htOvV43Hw5K05g0SF3po69HncLyma3BtgpqYSdzRG4s=";
-      patches = [ ];
-    };
-    ipxe = {
-      rev = "1d1cf74a5e58811822bee4b3da3cff7282fcdfca";
-      hash = "sha256-8pwoPrmkpL6jIM+Y/C0xSvyrBM/Uv0D1GuBwNm+0DHU=";
-      patches = [ ];
-    };
-  };
-}) ({ ocamlPackages = ocaml-ng.ocamlPackages_4_14; } // genericDefinition)
diff --git a/pkgs/applications/virtualization/xen/4.19/default.nix b/pkgs/applications/virtualization/xen/4.19/default.nix
deleted file mode 100644
index a1b133704285..000000000000
--- a/pkgs/applications/virtualization/xen/4.19/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  fetchpatch,
-  callPackage,
-  ocaml-ng,
-  ...
-}@genericDefinition:
-
-let
-  upstreamPatches = import ../generic/patches.nix {
-    inherit lib;
-    inherit fetchpatch;
-  };
-
-  upstreamPatchList = lib.lists.flatten (
-    with upstreamPatches;
-    [
-      QUBES_REPRODUCIBLE_BUILDS
-      XSA_460
-      XSA_461
-      XSA_462
-    ]
-  );
-in
-
-callPackage (import ../generic/default.nix {
-  pname = "xen";
-  branch = "4.19";
-  version = "4.19.0";
-  latest = true;
-  pkg = {
-    xen = {
-      rev = "026c9fa29716b0ff0f8b7c687908e71ba29cf239";
-      hash = "sha256-Q6x+2fZ4ITBz6sKICI0NHGx773Rc919cl+wzI89UY+Q=";
-      patches = [ ] ++ upstreamPatchList;
-    };
-    qemu = {
-      rev = "0df9387c8983e1b1e72d8c574356f572342c03e6";
-      hash = "sha256-BX+LXfNzwdUMALwwI1ZDW12dJ357oynjnrboLHREDGQ=";
-      patches = [ ];
-    };
-    seaBIOS = {
-      rev = "a6ed6b701f0a57db0569ab98b0661c12a6ec3ff8";
-      hash = "sha256-hWemj83cxdY8p+Jhkh5GcPvI0Sy5aKYZJCsKDjHTUUk=";
-      patches = [ ];
-    };
-    ovmf = {
-      rev = "ba91d0292e593df8528b66f99c1b0b14fadc8e16";
-      hash = "sha256-htOvV43Hw5K05g0SF3po69HncLyma3BtgpqYSdzRG4s=";
-      patches = [ ];
-    };
-    ipxe = {
-      rev = "1d1cf74a5e58811822bee4b3da3cff7282fcdfca";
-      hash = "sha256-8pwoPrmkpL6jIM+Y/C0xSvyrBM/Uv0D1GuBwNm+0DHU=";
-      patches = [ ];
-    };
-  };
-}) ({ ocamlPackages = ocaml-ng.ocamlPackages_4_14; } // genericDefinition)
diff --git a/pkgs/applications/virtualization/xen/README.md b/pkgs/applications/virtualization/xen/README.md
deleted file mode 100644
index 20c45f867dcc..000000000000
--- a/pkgs/applications/virtualization/xen/README.md
+++ /dev/null
@@ -1,158 +0,0 @@
-<p align="center">
-  <a href="https://xenproject.org/">
-    <picture>
-      <source
-        media="(prefers-color-scheme: light)"
-        srcset="https://downloads.xenproject.org/Branding/Logos/Green+Black/xen_project_logo_dualcolor_2000x832.png">
-      <source
-        media="(prefers-color-scheme: dark)"
-        srcset="https://xenproject.org/wp-content/uploads/sites/79/2018/09/logo_xenproject.png">
-      <img
-        src="https://downloads.xenproject.org/Branding/Logos/Green+Black/xen_project_logo_dualcolor_2000x832.png"
-        width="512px"
-        alt="Xen Project Logo">
-    </picture>
-  </a>
-</p>
-
-# Xen Project Hypervisor <a href="https://xenproject.org/"><img src="https://downloads.xenproject.org/Branding/Mascots/Xen-Fu-Panda-2000px.png" width="48px" align="top" alt="Xen Fu Panda"></a>
-
-This directory includes the build recipes for the [Xen Project Hypervisor](https://xenproject.org/).
-
-Some other notable packages that compose the Xen Project Ecosystem include:
-
-- `ocamlPackages.xenstore`: Mirage's `oxenstore` implementation.
-- `ocamlPackages.vchan`: Mirage's `xen-vchan` implementation.
-- `ocamlPackages.xenstore-tool`: XAPI's `oxenstore` utilities.
-- `xen-guest-agent`: Guest drivers for UNIX domUs.
-- `win-pvdrivers`: Guest drivers for Windows domUs.
-- `xtf`: The Xen Test Framework.
-
-## Updating
-
-### Manually
-
-1. Create one directory per branch.
-1. [Update](https://xenbits.xenproject.org/gitweb/) the `default.nix` files for
-   the branches that already exist and copy a new one to any branches that do
-   not yet exist in Nixpkgs.
-   - Do not forget to set the `branch`, `version`, and `latest` attributes for
-     each of the `default.nix` files.
-   - The revisions are preferably commit hashes, but tag names are acceptable
-     as well.
-1. Make sure all branches build. (Both the `standard` and `slim` versions)
-1. Use the NixOS module to test if dom0 boots successfully on all new versions.
-1. Make sure the `meta` attributes evaluate to something that makes sense. The
-   following one-line command is useful for testing this:
-
-   ```console
-   xenToEvaluate=xen; echo -e "\033[1m$(nix eval .#"$xenToEvaluate".meta.description --raw 2> /dev/null)\033[0m\n\n$(nix eval .#"$xenToEvaluate".meta.longDescription --raw 2> /dev/null)"
-   ```
-
-   Change the value of `xenToEvaluate` to evaluate all relevant Xen packages.
-1. Run `xtf --all --host` as root when booted into the Xen update, and make
-   sure no tests fail.
-1. Clean up your changes and commit them, making sure to follow the
-   [Nixpkgs Contribution Guidelines](../../../../CONTRIBUTING.md).
-1. Open a PR and await a review from the current maintainers.
-
-## Features
-
-### Pre-fetched Sources
-
-On a typical Xen build, the Xen Makefiles will fetch more required sources with
-`git` and `wget`. Due to the Nix Sandbox, build-time fetching will fail, so we
-pre-fetch the required sources before building.[^1] To accomplish this, we have
-a `prefetchedSources` attribute that contains the required derivations, if they
-are requested by the main Xen build.
-
-### EFI
-
-Building `xen.efi` requires an `ld` with PE support.[^2]
-
-We use a `makeFlag` to override the `$LD` environment variable to point to our
-patched `efiBinutils`. For more information, see the comment in `./generic/default.nix`.
-
-> [!TIP]
-> If you are certain you will not be running Xen in an x86 EFI environment, disable
-the `withEFI` flag with an [override](https://nixos.org/manual/nixpkgs/stable/#chap-overrides)
-to save you the need to compile `efiBinutils`.
-
-### Default Overrides
-
-By default, Xen also builds
-[QEMU](https://www.qemu.org/),
-[SeaBIOS](https://www.seabios.org/SeaBIOS),
-[OVMF](https://github.com/tianocore/tianocore.github.io/wiki/OVMF) and
-[iPXE](https://ipxe.org/).
-
-- QEMU is used for stubdomains and handling devices.
-- SeaBIOS is the default legacy BIOS ROM for HVM domains.
-- OVMF is the default UEFI ROM for HVM domains.
-- iPXE provides a PXE boot environment for HVMs.
-
-However, those packages are already available on Nixpkgs, and Xen does not
-necessarily need to build them into the main hypervisor build. For this reason,
-we also have the `withInternal<Component>` flags, which enables and disables
-building those built-in components. The two most popular Xen configurations will
-be the default build, with all built-in components, and a `slim` build, with none
-of those components. To simplify this process, the `./packages.nix` file includes
-the `xen-slim` package overrides that have all `withInternal<Component>` flags
-disabled. See the `meta.longDescription` attribute for the `xen-slim` packages
-for more information.
-
-## Security
-
-We aim to support all **security-supported** versions of Xen at any given time.
-See the [Xen Support Matrix](https://xenbits.xen.org/docs/unstable/support-matrix.html)
-for a list of versions. As soon as a version is no longer **security-supported**,
-it should be removed from Nixpkgs.
-
-> [!CAUTION]
-> Pull requests that introduce XSA patches
-should have the `1.severity: security` label.
-
-### Maintainers
-
-Xen is a particularly complex piece of software, so we are always looking for new
-maintainers. Help out by [making and triaging issues](https://github.com/NixOS/nixpkgs/issues/new/choose),
-[sending build fixes and improvements through PRs](https://github.com/NixOS/nixpkgs/compare),
-updating the branches, and [patching security flaws](https://xenbits.xenproject.org/xsa/).
-
-We are also looking for testers, particularly those who can test Xen on AArch64
-machines. Open issues for any build failures or runtime errors you find!
-
-## Tests
-
-So far, we only have had one simple automated test that checks for
-the correct `pkg-config` output files.
-
-Due to Xen's nature as a type-1 hypervisor, it is not a trivial matter to design
-new tests, as even basic functionality requires a machine booted in a dom0
-kernel. For this reason, most testing done with this package must be done
-manually in a NixOS machine with `virtualisation.xen.enable` set to `true`.
-
-Another unfortunate thing is that none of the Xen commands have a `--version`
-flag. This means that `testers.testVersion` cannot ascertain the Xen version.
-The only way to verify that you have indeed built the correct version is to
-boot into the freshly built Xen kernel and run `xl info`.
-
-<p align="center">
-  <a href="https://xenproject.org/">
-    <img
-      src="https://downloads.xenproject.org/Branding/Mascots/Xen%20Big%20Panda%204242x3129.png"
-      width="96px"
-      alt="Xen Fu Panda">
-  </a>
-</p>
-
-[^1]: We also produce fake `git`, `wget` and `hostname` binaries that do nothing,
-      to prevent the build from failing because Xen cannot fetch the sources that
-      were already fetched by Nix.
-[^2]: From the [Xen Documentation](https://xenbits.xenproject.org/docs/unstable/misc/efi.html):
-      > For x86, building `xen.efi` requires `gcc` 4.5.x or above (4.6.x or newer
-      recommended, as 4.5.x was probably never really tested for this purpose)
-      and `binutils` 2.22 or newer. Additionally, the `binutils` build must be
-      configured to include support for the x86_64-pep emulation (i.e.
-      `--enable-targets=x86_64-pep` or an option of equivalent effect should be
-      passed to the configure script).
diff --git a/pkgs/applications/virtualization/xen/packages.nix b/pkgs/applications/virtualization/xen/packages.nix
deleted file mode 100644
index fe759709770f..000000000000
--- a/pkgs/applications/virtualization/xen/packages.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  python3Packages,
-  python311Packages,
-  callPackage,
-}:
-let
-  standard = {
-    # Broken with python 3.12+ when using internal QEMU due to https://github.com/NixOS/nixpkgs/issues/253751
-    python3Packages = python311Packages;
-    meta = {
-      description = "Standard";
-      longDescription = ''
-        Standard version of the Xen Project Hypervisor. Uses forks of QEMU, SeaBIOS,
-        OVMF and iPXE provided by the Xen Project. This provides the vanilla Xen
-        experience, but wastes space and build time. A typical NixOS setup that runs
-        lots of VMs will usually need to build two different versions of QEMU when using
-        this Xen derivation (one fork and upstream).
-      '';
-    };
-  };
-  slim = {
-    inherit python3Packages;
-    meta = {
-      description = "Without Internal Components";
-      longDescription = ''
-        Slimmed-down version of the Xen Project Hypervisor that reuses nixpkgs packages
-        as much as possible. Instead of using the Xen Project forks for various internal
-        components, this version uses `seabios`, `ovmf` and `ipxe` from Nixpkgs. These
-        components may ocasionally get out of sync with the hypervisor itself, but this
-        builds faster and uses less space than the default derivation.
-      '';
-    };
-  };
-in
-# TODO: generalise this to automatically generate both Xen variants for each ./<version>/default.nix.
-rec {
-  xen_4_19 = callPackage ./4.19/default.nix {
-    inherit (standard) meta python3Packages;
-  };
-  xen_4_19-slim = xen_4_19.override {
-    withInternalQEMU = false;
-    withInternalSeaBIOS = false;
-    withInternalOVMF = false;
-    withInternalIPXE = false;
-    inherit (slim) meta python3Packages;
-  };
-
-  xen_4_18 = callPackage ./4.18/default.nix {
-    inherit (standard) meta python3Packages;
-  };
-  xen_4_18-slim = xen_4_18.override {
-    withInternalQEMU = false;
-    withInternalSeaBIOS = false;
-    withInternalOVMF = false;
-    withInternalIPXE = false;
-    inherit (slim) meta python3Packages;
-  };
-
-  xen_4_17 = callPackage ./4.17/default.nix {
-    inherit (standard) meta python3Packages;
-  };
-  xen_4_17-slim = xen_4_17.override {
-    withInternalQEMU = false;
-    withInternalSeaBIOS = false;
-    withInternalOVMF = false;
-    withInternalIPXE = false;
-    inherit (slim) meta;
-    # Broken with python 3.12+ due to distutils missing.
-    python3Packages = python311Packages;
-  };
-}
diff --git a/pkgs/by-name/xe/xen/README.md b/pkgs/by-name/xe/xen/README.md
new file mode 100644
index 000000000000..df3b71b3c956
--- /dev/null
+++ b/pkgs/by-name/xe/xen/README.md
@@ -0,0 +1,133 @@
+<p align="center">
+  <a href="https://xenproject.org/">
+    <picture>
+      <source
+        media="(prefers-color-scheme: light)"
+        srcset="https://downloads.xenproject.org/Branding/Logos/Green+Black/xen_project_logo_dualcolor_2000x832.png">
+      <source
+        media="(prefers-color-scheme: dark)"
+        srcset="https://xenproject.org/wp-content/uploads/sites/79/2018/09/logo_xenproject.png">
+      <img
+        src="https://downloads.xenproject.org/Branding/Logos/Green+Black/xen_project_logo_dualcolor_2000x832.png"
+        width="512px"
+        alt="Xen Project Logo">
+    </picture>
+  </a>
+</p>
+
+# Xen Project Hypervisor <a href="https://xenproject.org/"><img src="https://downloads.xenproject.org/Branding/Mascots/Xen-Fu-Panda-2000px.png" width="48px" align="top" alt="Xen Fu Panda"></a>
+
+This directory begins the [Xen Project Hypervisor](https://xenproject.org/) build process.
+
+Some other notable packages that compose the Xen Project Ecosystem include:
+
+- `ocamlPackages.xenstore`: Mirage's `oxenstore` implementation.
+- `ocamlPackages.vchan`: Mirage's `xen-vchan` implementation.
+- `ocamlPackages.xenstore-tool`: XAPI's `oxenstore` utilities.
+- `xen-guest-agent`: Guest drivers for UNIX domUs.
+- `win-pvdrivers`: Guest drivers for Windows domUs.
+- `xtf`: The Xen Test Framework.
+
+## Updating
+
+### Manually
+
+1. [Update](https://xenbits.xenproject.org/gitweb/) the `package.nix` file for
+   the latest branch of Xen.
+   - Do not forget to set the `branch`, `version`, and `latest` attributes.
+   - The revisions are preferably commit hashes, but tag names are acceptable
+     as well.
+1. Make sure it builds.
+1. Use the NixOS module to test if dom0 boots successfully on the new version.
+1. Make sure the `meta` attributes evaluate to something that makes sense. The
+   following one-line command is useful for testing this:
+
+   ```console
+   echo -e "\033[1m$(nix eval .#xen.meta.description --raw 2> /dev/null)\033[0m\n\n$(nix eval .#xen.meta.longDescription --raw 2> /dev/null)"
+   ```
+
+1. Run `xtf --all --host` as root when booted into the Xen update, and make
+   sure no important tests fail.
+1. Clean up your changes and commit them, making sure to follow the
+   [Nixpkgs Contribution Guidelines](../../../../CONTRIBUTING.md).
+1. Open a PR and await a review from the current maintainers.
+
+## Features
+
+### Generic Builder
+
+`buildXenPackage` is a helpful utility capable of building Xen when passed
+certain attributes. The `package.nix` file on this directory includes all
+important attributes for building a Xen package with Nix. Downstreams can
+pin their Xen revision or include extra patches if the default Xen package
+does not meet their needs.
+
+### EFI
+
+Building `xen.efi` requires an `ld` with PE support.[^2]
+
+We use a `makeFlag` to override the `$LD` environment variable to point to our
+patched `efiBinutils`. For more information, see the comment in `pkgs/build-support/xen/default.nix`.
+
+> [!TIP]
+> If you are certain you will not be running Xen in an x86 EFI environment, disable
+the `withEFI` flag with an [override](https://nixos.org/manual/nixpkgs/stable/#chap-overrides)
+to save you the need to compile `efiBinutils`.
+
+## Security
+
+We aim to support the **latest** version of Xen at any given time.
+See the [Xen Support Matrix](https://xenbits.xen.org/docs/unstable/support-matrix.html)
+for a list of versions. As soon as a version is no longer the newest, it should
+be removed from Nixpkgs (`master`). If you need earlier versions of Xen, consider
+building your own Xen by following the instructions in the **Generic Builder**
+section.
+
+> [!CAUTION]
+> Pull requests that introduce XSA patches
+should have the `1.severity: security` label.
+
+### Maintainers
+
+Xen is a particularly complex piece of software, so we are always looking for new
+maintainers. Help out by [making and triaging issues](https://github.com/NixOS/nixpkgs/issues/new/choose),
+[sending build fixes and improvements through PRs](https://github.com/NixOS/nixpkgs/compare),
+updating the branches, and [patching security flaws](https://xenbits.xenproject.org/xsa/).
+
+We are also looking for testers, particularly those who can test Xen on AArch64
+machines. Open issues for any build failures or runtime errors you find!
+
+## Tests
+
+So far, we only have had one simple automated test that checks for
+the correct `pkg-config` output files.
+
+Due to Xen's nature as a type-1 hypervisor, it is not a trivial matter to design
+new tests, as even basic functionality requires a machine booted in a dom0
+kernel. For this reason, most testing done with this package must be done
+manually in a NixOS machine with `virtualisation.xen.enable` set to `true`.
+
+Another unfortunate thing is that none of the Xen commands have a `--version`
+flag. This means that `testers.testVersion` cannot ascertain the Xen version.
+The only way to verify that you have indeed built the correct version is to
+boot into the freshly built Xen kernel and run `xl info`.
+
+<p align="center">
+  <a href="https://xenproject.org/">
+    <img
+      src="https://downloads.xenproject.org/Branding/Mascots/Xen%20Big%20Panda%204242x3129.png"
+      width="96px"
+      alt="Xen Fu Panda">
+  </a>
+</p>
+
+[^1]: We also produce fake `git`, `wget` and `hostname` binaries that do nothing,
+      to prevent the build from failing because Xen cannot fetch the sources that
+      were already fetched by Nix.
+[^2]: From the [Xen Documentation](https://xenbits.xenproject.org/docs/unstable/misc/efi.html):
+      > For x86, building `xen.efi` requires `gcc` 4.5.x or above (4.6.x or newer
+      recommended, as 4.5.x was probably never really tested for this purpose)
+      and `binutils` 2.22 or newer. Additionally, the `binutils` build must be
+      configured to include support for the x86_64-pep emulation (i.e.
+      `--enable-targets=x86_64-pep` or an option of equivalent effect should be
+      passed to the configure script).
diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
new file mode 100644
index 000000000000..6f527cda1e7b
--- /dev/null
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -0,0 +1,11 @@
+{
+  buildXenPackage,
+  python3Packages,
+}:
+
+buildXenPackage.override { inherit python3Packages; } {
+  pname = "xen";
+  version = "4.19.0";
+  rev = "026c9fa29716b0ff0f8b7c687908e71ba29cf239";
+  hash = "sha256-Q6x+2fZ4ITBz6sKICI0NHGx773Rc919cl+wzI89UY+Q=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba6276ad8dd4..1f9dd0ae13a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26413,10 +26413,9 @@ with pkgs;
     glusterfsSupport = lib.meta.availableOn stdenv.hostPlatform glusterfs && lib.meta.availableOn stdenv.hostPlatform libuuid;
   });
 
-  # See `xenPackages` source for explanations.
   # Building with `xen` instead of `xen-slim` is possible, but makes no sense.
-  qemu_xen_4_19 = lowPrio (qemu.override { hostCpuTargets = [ "i386-softmmu" ]; xenSupport = true; xen = xenPackages.xen_4_19-slim; });
-  qemu_xen_4_18 = lowPrio (qemu.override { hostCpuTargets = [ "i386-softmmu" ]; xenSupport = true; xen = xenPackages.xen_4_18-slim; });
+  qemu_xen_4_19 = lowPrio (qemu.override { hostCpuTargets = [ "i386-softmmu" ]; xenSupport = true; xen = xen_4_19-slim; });
+  qemu_xen_4_18 = lowPrio (qemu.override { hostCpuTargets = [ "i386-softmmu" ]; xenSupport = true; xen = xen_4_18-slim; });
   qemu_xen = qemu_xen_4_19;
 
   qemu_test = lowPrio (qemu.override { hostCpuOnly = true; nixosTestRunner = true; });
@@ -33848,10 +33847,6 @@ with pkgs;
 
   xdotool = callPackage ../tools/X11/xdotool { };
 
-  xenPackages = recurseIntoAttrs (callPackage ../applications/virtualization/xen/packages.nix {});
-
-  xen = xenPackages.xen_4_19;
-  xen-slim = xenPackages.xen_4_19-slim;
   buildXenPackage = callPackage ../build-support/xen { };
 
   xkbset = callPackage ../tools/X11/xkbset { };
