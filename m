From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] intel-oneapi-basekit: init at 2025.2.0.592
Date: Sun, 13 Jul 2025 19:39:24 +0000
Message-ID: <424900.patch.49f95c5947a8@nixpkgs.nixlore.dev>
In-Reply-To: <424900@nixpkgs.nixlore.dev>
References: <424900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424900/commits/49f95c5947a8e15b237939d01f8fcf872e6e1b7a
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../group-dependencies.sh                     |  45 +++
 .../in/intel-oneapi-basekit/installer.nix     | 325 ++++++++++++++++++
 .../in/intel-oneapi-basekit/package.nix       |   7 +
 .../by-name/in/intel-oneapi-basekit/update.sh |  86 +++++
 4 files changed, 463 insertions(+)
 create mode 100755 pkgs/by-name/in/intel-oneapi-basekit/group-dependencies.sh
 create mode 100644 pkgs/by-name/in/intel-oneapi-basekit/installer.nix
 create mode 100644 pkgs/by-name/in/intel-oneapi-basekit/package.nix
 create mode 100755 pkgs/by-name/in/intel-oneapi-basekit/update.sh

diff --git a/pkgs/by-name/in/intel-oneapi-basekit/group-dependencies.sh b/pkgs/by-name/in/intel-oneapi-basekit/group-dependencies.sh
new file mode 100755
index 000000000000..4723abfe1b42
--- /dev/null
+++ b/pkgs/by-name/in/intel-oneapi-basekit/group-dependencies.sh
@@ -0,0 +1,45 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p ripgrep gawk coreutils
+
+# Pipe the toolkit build log through this script to see
+# which components are missing which dependencies.
+#
+# For example:
+# $ nix log /nix/store/k5p88p8qih7aw7fs2yvxgz37sc8dr4mx-intel-oneapi-hpckit-2025.2.0.575.drv | ./group-dependencies.sh
+# advisor:
+#   - libgdbm_compat.so.4
+#   - libgdbm.so.4
+#   - libXxf86vm.so.1
+#
+# vtune:
+#   - libgdbm_compat.so.4
+#   - libgdbm.so.4
+#   - libopencl-clang.so.14
+
+rg "error: auto-patchelf could not satisfy dependency (.+?) wanted by (.+)" -r '$2: $1' | \
+  awk '
+    BEGIN { FS = ": "; OFS = ": " }
+
+    # Nearly everything requires libz.so.1, so we filter it out for brevity
+    $2 == "libz.so.1" { next }
+
+    # Group dependencies by the OneAPI component they are a part of
+    # (like mpi, advisor, compiler, ...)
+    {
+      if (match($1, /\/opt\/intel\/oneapi\/([^\/]+)/, a)) {
+        print a[1], $2
+      } else {
+        print "other", $2
+      }
+    }
+  ' | \
+  sort -u | \
+  awk '
+    BEGIN { FS = ": " }
+    $1 != last_group {
+      if (NR > 1) { print "" } # Add space between groups
+      print $1 ":"
+      last_group = $1
+    }
+    { print "  - " $2 }
+  '
diff --git a/pkgs/by-name/in/intel-oneapi-basekit/installer.nix b/pkgs/by-name/in/intel-oneapi-basekit/installer.nix
new file mode 100644
index 000000000000..901ba4276ba8
--- /dev/null
+++ b/pkgs/by-name/in/intel-oneapi-basekit/installer.nix
@@ -0,0 +1,325 @@
+{
+  buildFHSEnv,
+  stdenv,
+  lib,
+  writeShellScript,
+  fetchurl,
+  autoPatchelfHook,
+
+  config,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
+  autoAddDriverRunpath,
+
+  # Core dependencies
+  level-zero,
+  zlib,
+  gcc,
+
+  # MPI dependencies
+  rdma-core,
+  numactl,
+  libpsm2,
+  ucx,
+  libuuid,
+
+  # UI dependencies
+  alsa-lib,
+  at-spi2-atk,
+  bzip2,
+  cairo,
+  libxcrypt-legacy,
+  cups, # .lib
+  dbus, # .lib
+  libdrm,
+  expat,
+  libffi_3_2_1,
+  libgbm,
+  gdbm_1_13,
+  glib,
+  ncurses5,
+  nspr,
+  nss,
+  pango,
+  sqlite,
+  systemd, # For libudev
+  # libuuid,
+  xorg, # .libX11, .libxcb, .libXcomposite, .libXdamage, .libXext, .libXfixes, .libXrandr
+  libxkbcommon,
+
+  # Advisor-only dependencies
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  gtk2,
+  # xorg.libXxf86vm
+
+  # VTune-only dependencies
+  elfutils,
+  gtk3,
+  libnotify,
+  opencl-clang_14,
+  xdg-utils,
+}:
+let
+  makeKit =
+    {
+      # "base" or "hpc"
+      kit,
+      version,
+      uuid,
+      sha256,
+    }:
+    let
+      withComponents =
+        # The components to install
+        # Note that because the offline installer is used, all components will still
+        # be downloaded, however only the selected components will be installed.
+        # Options:
+        # "all", "default", or ["foo", "bar", ...], ["default", "foo", ...] where foo, bar
+        # are components of the Intel OneAPI HPC Toolkit like:
+        #  intel.oneapi.lin.dpcpp-cpp-compiler
+        #  intel.oneapi.lin.dpl
+        #  intel.oneapi.lin.vtune
+        #  ...
+        # or "list", which is a utility that makes the installer list the available components
+        # and exit with a non-zero status code, so that you can see the available components
+        # without running the installer yourself
+        components:
+        let
+          components_all = components == "all";
+          components_default =
+            components == "default" || (lib.isList components && lib.elem "default" components);
+          components_string =
+            if lib.isString components then
+              if components_all || components_default || components == "list" then
+                components
+              else
+                throw "Invalid string for Intel oneAPI components specification. Expected 'all', 'default' or 'list', but got \"${components}\"."
+            else if lib.isList components then
+              if lib.all lib.isString components then
+                if lib.elem "default" components then
+                  let
+                    # "default" is a special-case, and the final string should start with it
+                    otherComponents = lib.filter (c: c != "default") components;
+                    orderedComponents = [ "default" ] ++ otherComponents;
+                  in
+                  lib.concatStringsSep ":" orderedComponents
+                else
+                  lib.concatStringsSep ":" components
+              else
+                throw "Invalid list for oneAPI components specification. The list must only contain strings representing component names."
+            else
+              throw "Invalid type for oneAPI components specification. Expected a string ('all', 'default' or 'list') or a list of component names, but got a ${lib.typeOf components}.";
+          components_used =
+            let
+              all_or_default = components_all || components_default;
+              has_component = c: lib.isList components && lib.elem c components;
+            in
+            {
+              # Even though it's not listed on the download page, both the Base and HPC kit include MPI.
+              mpi = all_or_default || has_component "intel.oneapi.lin.mpi.devel";
+              vtune = all_or_default || has_component "intel.oneapi.lin.vtune";
+              advisor = all_or_default || has_component "intel.oneapi.lin.advisor";
+              ui = components_used.vtune || components_used.advisor;
+            };
+        in
+        stdenv.mkDerivation (finalAttrs: {
+          pname = "intel-oneapi-${kit}kit";
+          inherit version;
+
+          src = fetchurl {
+            url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/${uuid}/intel-oneapi-${kit}-toolkit-${version}_offline.sh";
+            inherit sha256;
+          };
+
+          unpackPhase = ''
+            runHook preUnpack
+
+            sh $src \
+              --extract-only --extract-folder . \
+              --remove-extracted-files no --log ./extract.log
+
+            runHook postUnpack
+          '';
+
+          nativeBuildInputs =
+            [ autoPatchelfHook ]
+            ++ lib.optionals cudaSupport [
+              autoAddDriverRunpath
+              cudaPackages.cuda_nvcc
+              (lib.getDev cudaPackages.cuda_cudart)
+            ];
+
+          buildInputs =
+            [
+              level-zero
+              zlib
+              gcc
+            ]
+            ++ lib.optionals components_used.mpi [
+              rdma-core
+              numactl
+              libpsm2
+              ucx
+              libuuid
+            ]
+            ++ lib.optionals components_used.ui [
+              alsa-lib
+              at-spi2-atk
+              bzip2
+              cairo
+              libxcrypt-legacy
+              cups.lib
+              dbus.lib
+              libdrm
+              expat
+              libffi_3_2_1
+              libgbm
+              gdbm_1_13
+              glib
+              ncurses5
+              nspr
+              nss
+              pango
+              sqlite
+              systemd # For libudev
+              libuuid
+              xorg.libX11
+              xorg.libxcb
+              xorg.libXcomposite
+              xorg.libXdamage
+              xorg.libXext
+              xorg.libXfixes
+              xorg.libXrandr
+              libxkbcommon
+            ]
+            ++ lib.optionals components_used.vtune [
+              elfutils
+              gtk3
+              libnotify
+              opencl-clang_14
+              xdg-utils
+            ]
+            ++ lib.optionals components_used.advisor [
+              fontconfig
+              freetype
+              gdk-pixbuf
+              gtk2
+              xorg.libXxf86vm
+            ];
+
+          installPhase =
+            let
+              # The installer will try to act as root if we don't wrap it like this.
+              # I could not get it to run using just fakeroot.
+              fhs = buildFHSEnv {
+                name = "oneapi-installer-fhs-env";
+
+                targetPkgs =
+                  pkgs:
+                  (with pkgs; [
+                    patchelf
+                    stdenv.cc.cc.lib
+                  ]);
+
+                nativeBuildInputs = [
+                  autoPatchelfHook
+                ];
+
+                # The installer also links to qt6 and other libraries,
+                # but these are only used for the GUI.
+                # Notably, these are vendored in $src/lib.
+                # The installer runs fine with just the C++ standard library however.
+                buildInputs = [
+                  stdenv.cc.cc.lib
+                ];
+
+                # This allows the installer to actually write to the $out directory.
+                # Otherwise you'd get permission denied errors.
+                extraBwrapArgs = [
+                  "--bind"
+                  "$out"
+                  "$out"
+                ];
+              };
+
+              install = writeShellScript "intel-oneapi-installer" ''
+                cd intel-oneapi-${kit}-toolkit-${version}_offline
+
+                patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+                  ./bootstrapper
+
+                if [ "$COMPONENTS" = "list" ]; then
+                  echo "Available components:"
+                  ./install.sh --list-components
+                  exit 1
+                fi
+
+                echo "Installing the following components: $COMPONENTS"
+
+                mkdir log
+                exec sh ./install.sh \
+                  --silent \
+                  --eula accept \
+                  --components "$COMPONENTS" \
+                  --log-dir ./log \
+                  --ignore-errors \
+                  --install-dir $OUT \
+              '';
+            in
+            ''
+              runHook preInstall
+
+              export OUT=$out/opt/intel/oneapi
+              export COMPONENTS=${components_string}
+              mkdir -p $OUT
+              ${fhs}/bin/oneapi-installer-fhs-env -- ${install}
+
+              runHook postInstall
+            '';
+
+          passthru = {
+            updateScript = writeShellScript "update-intel-oneapi-${kit}kit" ''${./update.sh} ${kit}'';
+            inherit makeKit withComponents;
+          };
+
+          autoPatchelfIgnoreMissingDeps = [
+            "libcuda.so.1"
+          ];
+
+          # When not installing all components there will be broken symlinks for each skipped component like this:
+          #   $out/opt/intel/oneapi/.toolkit_linking_tool/.envs/2025.2/oneapi-${kit}-toolkit/<uninstalled-component>
+          dontCheckForBrokenSymlinks = true;
+
+          meta =
+            {
+              license = lib.licenses.unfree;
+              platforms = lib.platforms.linux;
+              maintainers = [ lib.maintainers.blenderfreaky ];
+            }
+            // (
+              let
+                year = lib.versions.major version;
+              in
+              if kit == "base" then
+                {
+                  description = "Intel OneAPI Base Toolkit";
+                  homepage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/base-toolkit.html";
+                  changelog = "https://www.intel.com/content/www/us/en/developer/articles/release-notes/oneapi-base-toolkit/${year}.html";
+                }
+              else if kit == "hpc" then
+                {
+                  description = "Intel oneAPI HPC Toolkit";
+                  homepage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/hpc-toolkit.html";
+                  changelog = "https://www.intel.com/content/www/us/en/developer/articles/release-notes/oneapi-hpc-toolkit/${year}.html";
+                }
+              else
+                throw "kit must be either 'base' or 'hpc'"
+            );
+        });
+    in
+    # By default we install all components
+    withComponents "all";
+in
+makeKit
diff --git a/pkgs/by-name/in/intel-oneapi-basekit/package.nix b/pkgs/by-name/in/intel-oneapi-basekit/package.nix
new file mode 100644
index 000000000000..ec68192b44c9
--- /dev/null
+++ b/pkgs/by-name/in/intel-oneapi-basekit/package.nix
@@ -0,0 +1,7 @@
+{ callPackage }:
+callPackage ./installer.nix { } {
+  kit = "base";
+  version = "2025.2.0.592";
+  uuid = "bd1d0273-a931-4f7e-ab76-6a2a67d646c7";
+  sha256 = "sha256-XPYLFTjtt02/ihxvDziGmCY52rcJu3V2PxelrO+6xTA=";
+}
diff --git a/pkgs/by-name/in/intel-oneapi-basekit/update.sh b/pkgs/by-name/in/intel-oneapi-basekit/update.sh
new file mode 100755
index 000000000000..7879e70a293f
--- /dev/null
+++ b/pkgs/by-name/in/intel-oneapi-basekit/update.sh
@@ -0,0 +1,86 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p ripgrep sd curl nix
+set -euo pipefail
+
+# The URLs will look like this:
+#   https://registrationcenter-download.intel.com/akdlm/IRC_NAS/bd1d0273-a931-4f7e-ab76-6a2a67d646c7/intel-oneapi-base-toolkit-2025.2.0.592_offline.sh
+#                                                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                           ^^^^^^^^^^^^ ^^^^^^
+#                                                               UUID                                                           Version      See below
+#
+# The code changes with new releases.
+#
+# Usage:
+#   ./update.sh base
+#   ./update.sh hpc
+
+# --- Argument Parsing ---
+if [[ $# -ne 1 ]]; then
+  echo "Error: Missing argument. Please specify 'base' or 'hpc'." >&2
+  echo "Usage: $0 <base|hpc>" >&2
+  exit 1
+fi
+
+nixpkgs="$(git rev-parse --show-toplevel || (printf 'Could not find root of nixpkgs repo\nAre we running from within the nixpkgs git repo?\n' >&2; exit 1))"
+
+KIT_NAME=$1
+DOWNLOAD_PAGE_URL=""
+
+# --- Set Kit-Specific Variables ---
+case "$KIT_NAME" in
+  base)
+    DOWNLOAD_PAGE_URL='https://www.intel.com/content/www/us/en/developer/tools/oneapi/base-toolkit-download.html?packages=oneapi-toolkit&oneapi-toolkit-os=linux&oneapi-lin=offline'
+    TARGET_FILE="$nixpkgs/pkgs/by-name/in/intel-oneapi-basekit/package.nix"
+    ;;
+  hpc)
+    DOWNLOAD_PAGE_URL='https://www.intel.com/content/www/us/en/developer/tools/oneapi/hpc-toolkit-download.html?packages=hpc-toolkit&hpc-toolkit-os=linux&hpc-toolkit-lin=offline'
+    TARGET_FILE="$nixpkgs/pkgs/by-name/in/intel-oneapi-hpckit/package.nix"
+    ;;
+  *)
+    echo "Error: Invalid argument '$KIT_NAME'. Please use 'base' or 'hpc'." >&2
+    echo "Usage: $0 <base|hpc>" >&2
+    exit 1
+    ;;
+esac
+
+echo "Updating Intel OneAPI $KIT_NAME Toolkit..."
+
+KIT_PATTERN="https://registrationcenter-download.intel.com/akdlm/IRC_NAS/([0-9a-z-]+)/intel-oneapi-${KIT_NAME}-toolkit-([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+)(_offline)?\.sh"
+
+echo "Fetching data from Intel's download page..."
+FOUND_URL=$(curl -s "$DOWNLOAD_PAGE_URL" | rg -o "$KIT_PATTERN" || true)
+
+if [[ -z "$FOUND_URL" ]]; then
+  echo "Error: Could not find a matching download URL on the page." >&2
+  exit 1
+fi
+
+echo "Successfully found a URL: $FOUND_URL"
+
+UUID=$(echo "$FOUND_URL" | rg -N "$KIT_PATTERN" --replace '$1')
+VERSION=$(echo "$FOUND_URL" | rg -N "$KIT_PATTERN" --replace '$2')
+
+# Reconstruct the URL to ensure it points to the offline installer, as sometimes
+# the page only links to the online one (which has the same UUID and version).
+FINAL_URL="https://registrationcenter-download.intel.com/akdlm/IRC_NAS/$UUID/intel-oneapi-${KIT_NAME}-toolkit-${VERSION}_offline.sh"
+
+echo "  -> Version: $VERSION"
+echo "  -> UUID:    $UUID"
+echo "  -> Final URL: $FINAL_URL"
+
+echo "Prefetching URL to calculate SRI hash..."
+SHA=$(nix-prefetch-url --type sha256 "$FINAL_URL")
+SRI_SHA=$(nix hash convert --hash-algo sha256 "$SHA")
+echo "  -> SRI Hash: $SRI_SHA"
+
+if [[ ! -f "$TARGET_FILE" ]]; then
+    echo "Error: Target file '$TARGET_FILE' not found." >&2
+    exit 1
+fi
+
+echo "Applying updates to $TARGET_FILE..."
+
+sd '(^\s*version\s*=\s*)".*?"' "\$1\"$VERSION\"" "$TARGET_FILE"
+sd '(^\s*uuid\s*=\s*)".*?"' "\$1\"$UUID\"" "$TARGET_FILE"
+sd '(^\s*sha256\s*=\s*)".*?"' "\$1\"$SRI_SHA\"" "$TARGET_FILE"
+
+echo "Successfully updated $TARGET_FILE."
