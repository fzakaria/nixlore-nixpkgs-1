From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libcosmicAppHook: init
Date: Sun, 29 Dec 2024 13:07:39 +0000
Message-ID: <369113.patch.360f951efc16@nixpkgs.nixlore.dev>
In-Reply-To: <369113@nixpkgs.nixlore.dev>
References: <369113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369113/commits/360f951efc16654d2590467dbe957b09fe819441
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/libcosmicAppHook/default.nix  | 75 +++++++++++++++
 .../libcosmicAppHook/libcosmic-app-hook.sh    | 91 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 168 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/libcosmicAppHook/default.nix
 create mode 100644 pkgs/build-support/setup-hooks/libcosmicAppHook/libcosmic-app-hook.sh

diff --git a/pkgs/build-support/setup-hooks/libcosmicAppHook/default.nix b/pkgs/build-support/setup-hooks/libcosmicAppHook/default.nix
new file mode 100644
index 000000000000..2bd41c70df7f
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/libcosmicAppHook/default.nix
@@ -0,0 +1,75 @@
+{
+  includeSettings ? true,
+  lib,
+  libGL,
+  libxkbcommon,
+  makeBinaryWrapper,
+  makeSetupHook,
+  pkg-config,
+  stdenv,
+  targetPackages,
+  vulkan-loader,
+  wayland,
+  xorg,
+}:
+
+makeSetupHook {
+  name = "libcosmic-app-hook";
+
+  propagatedBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  # TODO: Xorg libs can be removed once tiny-xlib is bumped above 0.2.2 in libcosmic/iced
+  depsTargetTargetPropagated =
+    assert (lib.assertMsg (!targetPackages ? raw) "libcosmicAppHook must be in nativeBuildInputs");
+    [
+      libGL
+      libxkbcommon
+      xorg.libX11
+      xorg.libXcursor
+      xorg.libXi
+      xorg.libXrandr
+    ]
+    ++ lib.optionals (!stdenv.isDarwin) [
+      wayland
+      vulkan-loader
+    ];
+
+  substitutions = {
+    fallbackXdgDirs = "${lib.optionalString includeSettings "${targetPackages.cosmic-settings}/share:"}${targetPackages.cosmic-icons}/share";
+
+    cargoLinkerVar = stdenv.hostPlatform.rust.cargoEnvVarTarget;
+    cargoLinkLibs = lib.escapeShellArgs (
+      [
+        # propagated from libGL
+        "EGL"
+        # propagated from libxkbcommon
+        "xkbcommon"
+        # propagated from xorg.libX11
+        "X11"
+        # propagated from xorg.libXcursor
+        "Xcursor"
+        # propagated from xorg.libXi
+        "Xi"
+        # propagated from xorg.libXrandr
+        "Xrandr"
+      ]
+      ++ lib.optionals (!stdenv.isDarwin) [
+        # propagated from wayland
+        "wayland-client"
+        # propagated from vulkan-loader
+        "vulkan"
+      ]
+    );
+  };
+
+  meta = with lib; {
+    description = "Setup hook for configuring and wrapping applications based on libcosmic";
+    maintainers = with maintainers; [
+      nyabinary
+      thefossguy
+    ];
+  };
+} ./libcosmic-app-hook.sh
diff --git a/pkgs/build-support/setup-hooks/libcosmicAppHook/libcosmic-app-hook.sh b/pkgs/build-support/setup-hooks/libcosmicAppHook/libcosmic-app-hook.sh
new file mode 100644
index 000000000000..c17ae4c41f9d
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/libcosmicAppHook/libcosmic-app-hook.sh
@@ -0,0 +1,91 @@
+# shellcheck shell=bash
+libcosmicAppWrapperArgs=()
+
+libcosmicAppVergenHook() {
+  if [ -z "${VERGEN_GIT_COMMIT_DATE-}" ]; then
+    # shellcheck disable=SC2155
+    export VERGEN_GIT_COMMIT_DATE="$(date --utc --date=@"$SOURCE_DATE_EPOCH" '+%Y-%m-%d')"
+  fi
+}
+
+libcosmicAppLinkerArgsHook() {
+  # Force linking to certain libraries like libEGL, which are always dlopen()ed
+  local flags="CARGO_TARGET_@cargoLinkerVar@_RUSTFLAGS"
+
+  export "$flags"="${!flags-} -C link-arg=-Wl,--push-state,--no-as-needed"
+  # shellcheck disable=SC2043
+  for lib in @cargoLinkLibs@; do
+      export "$flags"="${!flags} -C link-arg=-l${lib}"
+  done
+  export "$flags"="${!flags} -C link-arg=-Wl,--pop-state"
+}
+
+preConfigurePhases+=" libcosmicAppVergenHook libcosmicAppLinkerArgsHook"
+
+# Add shell hook for use in dev shells
+if [ -n "${IN_NIX_SHELL-}" ] && [ -z "${shellHook-}" ]; then
+    shellHook="libcosmicAppLinkerArgsHook && export RUSTFLAGS=\$CARGO_TARGET_@cargoLinkerVar@_RUSTFLAGS CARGO_TARGET_@cargoLinkerVar@_RUSTFLAGS="
+fi
+
+libcosmicAppWrapperArgsHook() {
+    if [ -d "${prefix:?}/share" ]; then
+        libcosmicAppWrapperArgs+=(--suffix XDG_DATA_DIRS : "$prefix/share")
+    fi
+
+    # add fallback schemas, icons, and settings paths
+    libcosmicAppWrapperArgs+=(--suffix XDG_DATA_DIRS : "@fallbackXdgDirs@")
+}
+
+preFixupPhases+=" libcosmicAppWrapperArgsHook"
+
+wrapLibcosmicApp() {
+    local program="$1"
+    shift 1
+    wrapProgram "$program" "${libcosmicAppWrapperArgs[@]}" "$@"
+}
+
+# Note: $libcosmicAppWrapperArgs still gets defined even if ${dontWrapLibcosmicApp-} is set
+libcosmicAppWrapHook() {
+    # guard against running multiple times (e.g. due to propagation)
+    [ -z "$libcosmicAppWrapHookHasRun" ] || return 0
+    libcosmicAppWrapHookHasRun=1
+
+    if [[ -z "${dontWrapLibcosmicApp:-}" ]]; then
+        targetDirsThatExist=()
+        targetDirsRealPath=()
+
+        # wrap binaries
+        targetDirs=("${prefix}/bin" "${prefix}/libexec")
+        for targetDir in "${targetDirs[@]}"; do
+            if [[ -d "${targetDir}" ]]; then
+                targetDirsThatExist+=("${targetDir}")
+                targetDirsRealPath+=("$(realpath "${targetDir}")/")
+                find "${targetDir}" -type f -executable -print0 |
+                    while IFS= read -r -d '' file; do
+                        echo "Wrapping program '${file}'"
+                        wrapLibcosmicApp "${file}"
+                    done
+            fi
+        done
+
+        # wrap links to binaries that point outside targetDirs
+        # Note: links to binaries within targetDirs do not need
+        #       to be wrapped as the binaries have already been wrapped
+        if [[ ${#targetDirsThatExist[@]} -ne 0 ]]; then
+            find "${targetDirsThatExist[@]}" -type l -xtype f -executable -print0 |
+                while IFS= read -r -d '' linkPath; do
+                    linkPathReal=$(realpath "${linkPath}")
+                    for targetPath in "${targetDirsRealPath[@]}"; do
+                        if [[ "$linkPathReal" == "$targetPath"* ]]; then
+                            echo "Not wrapping link: '$linkPath' (already wrapped)"
+                            continue 2
+                        fi
+                    done
+                    echo "Wrapping link: '$linkPath'"
+                    wrapLibcosmicApp "${linkPath}"
+                done
+        fi
+    fi
+}
+
+fixupOutputHooks+=(libcosmicAppWrapHook)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78a61fe67a34..8cdadc466c02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3993,6 +3993,8 @@ with pkgs;
     autoconf = buildPackages.autoconf269;
   };
 
+  libcosmicAppHook = callPackage ../build-support/setup-hooks/libcosmicAppHook {};
+
   libcryptui = callPackage ../development/libraries/libcryptui {
     autoreconfHook = buildPackages.autoreconfHook269;
     gtk3 = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
