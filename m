From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _1password-gui: move to by-name
Date: Fri, 09 May 2025 03:24:39 +0000
Message-ID: <405460.patch.16985aed9a8a@nixpkgs.nixlore.dev>
In-Reply-To: <405460@nixpkgs.nixlore.dev>
References: <405460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405460/commits/16985aed9a8a336578cba4af9ab755f35fab0980
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/1password-gui/darwin.nix             |  33 ----
 .../misc/1password-gui/default.nix            |  63 -------
 .../applications/misc/1password-gui/linux.nix | 156 ------------------
 .../misc/1password-gui/sources.json           |  38 -----
 .../applications/misc/1password-gui/update.sh |  84 ----------
 .../misc/1password-gui/versions.json          |   6 -
 pkgs/by-name/_1/_1password-gui/darwin.nix     |  33 ++++
 pkgs/by-name/_1/_1password-gui/linux.nix      | 156 ++++++++++++++++++
 pkgs/by-name/_1/_1password-gui/package.nix    |  63 +++++++
 pkgs/by-name/_1/_1password-gui/sources.json   |  38 +++++
 pkgs/by-name/_1/_1password-gui/update.sh      |  84 ++++++++++
 pkgs/by-name/_1/_1password-gui/versions.json  |   6 +
 pkgs/top-level/all-packages.nix               |   2 -
 13 files changed, 380 insertions(+), 382 deletions(-)
 delete mode 100644 pkgs/applications/misc/1password-gui/darwin.nix
 delete mode 100644 pkgs/applications/misc/1password-gui/default.nix
 delete mode 100644 pkgs/applications/misc/1password-gui/linux.nix
 delete mode 100644 pkgs/applications/misc/1password-gui/sources.json
 delete mode 100755 pkgs/applications/misc/1password-gui/update.sh
 delete mode 100644 pkgs/applications/misc/1password-gui/versions.json
 create mode 100644 pkgs/by-name/_1/_1password-gui/darwin.nix
 create mode 100644 pkgs/by-name/_1/_1password-gui/linux.nix
 create mode 100644 pkgs/by-name/_1/_1password-gui/package.nix
 create mode 100644 pkgs/by-name/_1/_1password-gui/sources.json
 create mode 100755 pkgs/by-name/_1/_1password-gui/update.sh
 create mode 100644 pkgs/by-name/_1/_1password-gui/versions.json

diff --git a/pkgs/applications/misc/1password-gui/darwin.nix b/pkgs/applications/misc/1password-gui/darwin.nix
deleted file mode 100644
index 66af74630c34..000000000000
--- a/pkgs/applications/misc/1password-gui/darwin.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  stdenv,
-  pname,
-  version,
-  src,
-  meta,
-  unzip,
-  undmg,
-}:
-
-stdenv.mkDerivation {
-  inherit
-    pname
-    version
-    src
-    meta
-    ;
-
-  nativeBuildInputs = [
-    unzip
-    undmg
-  ];
-
-  sourceRoot = ".";
-
-  installPhase = ''
-    mkdir -p $out/Applications
-    cp -r *.app $out/Applications
-  '';
-
-  # 1Password is notarized.
-  dontFixup = true;
-}
diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
deleted file mode 100644
index e4a9866ff3f2..000000000000
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  stdenv,
-  callPackage,
-  channel ? "stable",
-  fetchurl,
-  lib,
-  # This is only relevant for Linux, so we need to pass it through
-  polkitPolicyOwners ? [ ],
-}:
-
-let
-  pname = "1password";
-
-  versions = builtins.fromJSON (builtins.readFile ./versions.json);
-  hostOs = if stdenv.hostPlatform.isLinux then "linux" else "darwin";
-  version = versions."${channel}-${hostOs}" or (throw "unknown channel-os ${channel}-${hostOs}");
-
-  sources = builtins.fromJSON (builtins.readFile ./sources.json);
-
-  src = fetchurl {
-    inherit
-      (sources.${channel}.${stdenv.system} or (throw "unsupported system ${stdenv.hostPlatform.system}"))
-      url
-      hash
-      ;
-  };
-
-  meta = {
-    description = "Multi-platform password manager";
-    homepage = "https://1password.com/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      khaneliman
-      timstott
-      savannidgerinel
-      sebtm
-      bdd
-    ];
-    platforms = builtins.attrNames sources.${channel};
-    mainProgram = "1password";
-  };
-
-in
-if stdenv.hostPlatform.isDarwin then
-  callPackage ./darwin.nix {
-    inherit
-      pname
-      version
-      src
-      meta
-      ;
-  }
-else
-  callPackage ./linux.nix {
-    inherit
-      pname
-      version
-      src
-      meta
-      polkitPolicyOwners
-      ;
-  }
diff --git a/pkgs/applications/misc/1password-gui/linux.nix b/pkgs/applications/misc/1password-gui/linux.nix
deleted file mode 100644
index 9998860829a8..000000000000
--- a/pkgs/applications/misc/1password-gui/linux.nix
+++ /dev/null
@@ -1,156 +0,0 @@
-{
-  lib,
-  stdenv,
-  pname,
-  version,
-  src,
-  meta,
-  makeShellWrapper,
-  wrapGAppsHook3,
-  alsa-lib,
-  at-spi2-atk,
-  at-spi2-core,
-  atk,
-  cairo,
-  cups,
-  dbus,
-  expat,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  libX11,
-  libXcomposite,
-  libXdamage,
-  libXext,
-  libXfixes,
-  libXrandr,
-  libdrm,
-  libxcb,
-  libxkbcommon,
-  libxshmfence,
-  libGL,
-  libappindicator-gtk3,
-  libgbm,
-  nspr,
-  nss,
-  pango,
-  systemd,
-  udev,
-  xdg-utils,
-
-  # The 1Password polkit file requires a list of users for whom polkit
-  # integrations should be enabled. This should be a list of strings that
-  # correspond to usernames.
-  polkitPolicyOwners ? [ ],
-}:
-let
-  # Convert the polkitPolicyOwners variable to a polkit-compatible string for the polkit file.
-  policyOwners = lib.concatStringsSep " " (map (user: "unix-user:${user}") polkitPolicyOwners);
-
-in
-stdenv.mkDerivation {
-  inherit
-    pname
-    version
-    src
-    meta
-    ;
-
-  nativeBuildInputs = [
-    makeShellWrapper
-    wrapGAppsHook3
-  ];
-  buildInputs = [ glib ];
-
-  dontConfigure = true;
-  dontBuild = true;
-  dontPatchELF = true;
-  dontWrapGApps = true;
-
-  installPhase =
-    let
-      rpath =
-        lib.makeLibraryPath [
-          alsa-lib
-          at-spi2-atk
-          at-spi2-core
-          atk
-          cairo
-          cups
-          dbus
-          expat
-          gdk-pixbuf
-          glib
-          gtk3
-          libX11
-          libXcomposite
-          libXdamage
-          libXext
-          libXfixes
-          libXrandr
-          libdrm
-          libxcb
-          libxkbcommon
-          libxshmfence
-          libGL
-          libappindicator-gtk3
-          libgbm
-          nspr
-          nss
-          pango
-          systemd
-        ]
-        + ":${lib.getLib stdenv.cc.cc}/lib64";
-    in
-    ''
-      runHook preInstall
-
-      mkdir -p $out/bin $out/share/1password
-      cp -a * $out/share/1password
-
-      # Desktop file
-      install -Dt $out/share/applications resources/${pname}.desktop
-      substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace 'Exec=/opt/1Password/${pname}' 'Exec=${pname}'
-
-    ''
-    + (lib.optionalString (polkitPolicyOwners != [ ]) ''
-      # Polkit file
-        mkdir -p $out/share/polkit-1/actions
-        substitute com.1password.1Password.policy.tpl $out/share/polkit-1/actions/com.1password.1Password.policy --replace "\''${POLICY_OWNERS}" "${policyOwners}"
-    '')
-    + ''
-
-      # Icons
-      cp -a resources/icons $out/share
-
-      interp="$(cat $NIX_CC/nix-support/dynamic-linker)"
-      patchelf --set-interpreter $interp $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign}
-      patchelf --set-rpath ${rpath}:$out/share/1password $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign}
-      for file in $(find $out -type f -name \*.so\* ); do
-        patchelf --set-rpath ${rpath}:$out/share/1password $file
-      done
-
-      ln -s $out/share/1password/op-ssh-sign $out/bin/op-ssh-sign
-
-      runHook postInstall
-    '';
-
-  preFixup = ''
-    # makeWrapper defaults to makeBinaryWrapper due to wrapGAppsHook
-    # but we need a shell wrapper specifically for `NIXOS_OZONE_WL`.
-    # Electron is trying to open udev via dlopen()
-    # and for some reason that doesn't seem to be impacted from the rpath.
-    # Adding udev to LD_LIBRARY_PATH fixes that.
-    # Make xdg-open overrideable at runtime.
-    makeShellWrapper $out/share/1password/1password $out/bin/1password \
-      "''${gappsWrapperArgs[@]}" \
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}
-      # Currently half broken on wayland (e.g. no copy functionality)
-      # See: https://github.com/NixOS/nixpkgs/pull/232718#issuecomment-1582123406
-      # Remove this comment when upstream fixes:
-      # https://1password.community/discussion/comment/624011/#Comment_624011
-      #--add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-  '';
-}
diff --git a/pkgs/applications/misc/1password-gui/sources.json b/pkgs/applications/misc/1password-gui/sources.json
deleted file mode 100644
index 21a56a04a856..000000000000
--- a/pkgs/applications/misc/1password-gui/sources.json
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  "stable": {
-    "x86_64-linux": {
-      "url": "https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.10.75.x64.tar.gz",
-      "hash": "sha256-HCVTOWRRCyQK0ZoLyxa2QmDE13ZBkK0rgyNGkBjqJlk="
-    },
-    "aarch64-linux": {
-      "url": "https://downloads.1password.com/linux/tar/stable/aarch64/1password-8.10.75.arm64.tar.gz",
-      "hash": "sha256-2Ro04Ky6rs5NBmcdmVpat0dZsHux2YYQFHqW50AMk8s="
-    },
-    "x86_64-darwin": {
-      "url": "https://downloads.1password.com/mac/1Password-8.10.75-x86_64.zip",
-      "hash": "sha256-ymYDF/4o4MKbqPumIv0+CJAHQH/JL1j+1FYMT8ddQJs="
-    },
-    "aarch64-darwin": {
-      "url": "https://downloads.1password.com/mac/1Password-8.10.75-aarch64.zip",
-      "hash": "sha256-3YRsZPgHzNVkoc41q+RWwrO9Yz8v8Owhcvpn0aQk5Gg="
-    }
-  },
-  "beta": {
-    "x86_64-linux": {
-      "url": "https://downloads.1password.com/linux/tar/beta/x86_64/1password-8.10.76-32.BETA.x64.tar.gz",
-      "hash": "sha256-149kU1CKQ0iLlD6O7jOjrcwwlxMdd5iAm53ILK2mv2o="
-    },
-    "aarch64-linux": {
-      "url": "https://downloads.1password.com/linux/tar/beta/aarch64/1password-8.10.76-32.BETA.arm64.tar.gz",
-      "hash": "sha256-xHurzI8OcooSOCkQlSgtOH1Bgdur2oO1sNwKUOvSckA="
-    },
-    "x86_64-darwin": {
-      "url": "https://downloads.1password.com/mac/1Password-8.10.76-32.BETA-x86_64.zip",
-      "hash": "sha256-LgDl5DLUdn4bSRXrx11QOv0J6VXyns+KQgbU/Y0JxDU="
-    },
-    "aarch64-darwin": {
-      "url": "https://downloads.1password.com/mac/1Password-8.10.76-32.BETA-aarch64.zip",
-      "hash": "sha256-mJFuejGiUKV0PEJF8ajiL3cMRQTRghoaCRyP8afatgY="
-    }
-  }
-}
diff --git a/pkgs/applications/misc/1password-gui/update.sh b/pkgs/applications/misc/1password-gui/update.sh
deleted file mode 100755
index 1d31ef972f76..000000000000
--- a/pkgs/applications/misc/1password-gui/update.sh
+++ /dev/null
@@ -1,84 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p jq gnupg
-#shellcheck shell=bash
-
-set -euo pipefail
-
-cd -- "$(dirname "${BASH_SOURCE[0]}")"
-
-mk_url() {
-  local \
-    base_url="https://downloads.1password.com" \
-    os="$1" \
-    channel="$2" \
-    arch="$3" \
-    version="$4"
-
-  if [[ ${os} == "linux" ]]; then
-    if [[ ${arch} == "x86_64" ]]; then
-      ext="x64.tar.gz"
-    else
-      ext="arm64.tar.gz"
-    fi
-    url="${base_url}/${os}/tar/${channel}/${arch}/1password-${version}.${ext}"
-  else
-    ext="${arch}.zip"
-    url="${base_url}/mac/1Password-${version}-${ext}"
-  fi
-
-  echo "${url}"
-}
-
-cleanup() {
-  if [[ -d ${TMP_GNUPGHOME-} ]]; then
-    rm -r "${TMP_GNUPGHOME}"
-  fi
-
-  if [[ -f ${JSON_HEAP-} ]]; then
-    rm "${JSON_HEAP}"
-  fi
-}
-
-trap cleanup EXIT
-
-# Get channel versions from versions.json
-declare -A versions
-while IFS='=' read -r key value; do
-  versions["${key}"]="${value}"
-done < <(jq -r 'to_entries[] | "\(.key)=\(.value)"' versions.json)
-
-TMP_GNUPGHOME=$(mktemp -dt 1password-gui.gnupghome.XXXXXX)
-export GNUPGHOME="${TMP_GNUPGHOME}"
-gpg --no-default-keyring --keyring trustedkeys.kbx \
-  --keyserver keyserver.ubuntu.com \
-  --receive-keys 3FEF9748469ADBE15DA7CA80AC2D62742012EA22
-
-JSON_HEAP=$(mktemp -t 1password-gui.jsonheap.XXXXXX)
-for channel in stable beta; do
-  for os in linux darwin; do
-    for arch in x86_64 aarch64; do
-      version="${versions[${channel}-${os}]}"
-      url=$(mk_url ${os} ${channel} ${arch} ${version})
-      nix store prefetch-file --json "${url}" | jq "
-        {
-          \"${channel}\": {
-             \"${arch}-${os}\": {
-               \"url\": \"${url}\",
-               \"hash\": .hash,
-               \"storePath\": .storePath
-             }
-           }
-        }" >> "${JSON_HEAP}"
-
-      # For some reason 1Password PGP signs only Linux binaries.
-      if [[ ${os} == "linux" ]]; then
-         gpgv \
-           $(nix store prefetch-file --json "${url}.sig" | jq -r .storePath) \
-           $(jq -r --slurp ".[-1].[].[].storePath" "${JSON_HEAP}")
-      fi
-    done
-  done
-done
-
-# Combine heap of hash+url objects into a single JSON object.
-jq --slurp 'reduce .[] as $x ({}; . * $x) | del (.[].[].storePath)' "${JSON_HEAP}" > sources.json
diff --git a/pkgs/applications/misc/1password-gui/versions.json b/pkgs/applications/misc/1password-gui/versions.json
deleted file mode 100644
index e7e7405d7283..000000000000
--- a/pkgs/applications/misc/1password-gui/versions.json
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  "stable-linux": "8.10.75",
-  "stable-darwin": "8.10.75",
-  "beta-linux":"8.10.76-32.BETA",
-  "beta-darwin": "8.10.76-32.BETA"
-}
diff --git a/pkgs/by-name/_1/_1password-gui/darwin.nix b/pkgs/by-name/_1/_1password-gui/darwin.nix
new file mode 100644
index 000000000000..66af74630c34
--- /dev/null
+++ b/pkgs/by-name/_1/_1password-gui/darwin.nix
@@ -0,0 +1,33 @@
+{
+  stdenv,
+  pname,
+  version,
+  src,
+  meta,
+  unzip,
+  undmg,
+}:
+
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  nativeBuildInputs = [
+    unzip
+    undmg
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+  '';
+
+  # 1Password is notarized.
+  dontFixup = true;
+}
diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
new file mode 100644
index 000000000000..9998860829a8
--- /dev/null
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -0,0 +1,156 @@
+{
+  lib,
+  stdenv,
+  pname,
+  version,
+  src,
+  meta,
+  makeShellWrapper,
+  wrapGAppsHook3,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libX11,
+  libXcomposite,
+  libXdamage,
+  libXext,
+  libXfixes,
+  libXrandr,
+  libdrm,
+  libxcb,
+  libxkbcommon,
+  libxshmfence,
+  libGL,
+  libappindicator-gtk3,
+  libgbm,
+  nspr,
+  nss,
+  pango,
+  systemd,
+  udev,
+  xdg-utils,
+
+  # The 1Password polkit file requires a list of users for whom polkit
+  # integrations should be enabled. This should be a list of strings that
+  # correspond to usernames.
+  polkitPolicyOwners ? [ ],
+}:
+let
+  # Convert the polkitPolicyOwners variable to a polkit-compatible string for the polkit file.
+  policyOwners = lib.concatStringsSep " " (map (user: "unix-user:${user}") polkitPolicyOwners);
+
+in
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  nativeBuildInputs = [
+    makeShellWrapper
+    wrapGAppsHook3
+  ];
+  buildInputs = [ glib ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontPatchELF = true;
+  dontWrapGApps = true;
+
+  installPhase =
+    let
+      rpath =
+        lib.makeLibraryPath [
+          alsa-lib
+          at-spi2-atk
+          at-spi2-core
+          atk
+          cairo
+          cups
+          dbus
+          expat
+          gdk-pixbuf
+          glib
+          gtk3
+          libX11
+          libXcomposite
+          libXdamage
+          libXext
+          libXfixes
+          libXrandr
+          libdrm
+          libxcb
+          libxkbcommon
+          libxshmfence
+          libGL
+          libappindicator-gtk3
+          libgbm
+          nspr
+          nss
+          pango
+          systemd
+        ]
+        + ":${lib.getLib stdenv.cc.cc}/lib64";
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p $out/bin $out/share/1password
+      cp -a * $out/share/1password
+
+      # Desktop file
+      install -Dt $out/share/applications resources/${pname}.desktop
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace 'Exec=/opt/1Password/${pname}' 'Exec=${pname}'
+
+    ''
+    + (lib.optionalString (polkitPolicyOwners != [ ]) ''
+      # Polkit file
+        mkdir -p $out/share/polkit-1/actions
+        substitute com.1password.1Password.policy.tpl $out/share/polkit-1/actions/com.1password.1Password.policy --replace "\''${POLICY_OWNERS}" "${policyOwners}"
+    '')
+    + ''
+
+      # Icons
+      cp -a resources/icons $out/share
+
+      interp="$(cat $NIX_CC/nix-support/dynamic-linker)"
+      patchelf --set-interpreter $interp $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign}
+      patchelf --set-rpath ${rpath}:$out/share/1password $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign}
+      for file in $(find $out -type f -name \*.so\* ); do
+        patchelf --set-rpath ${rpath}:$out/share/1password $file
+      done
+
+      ln -s $out/share/1password/op-ssh-sign $out/bin/op-ssh-sign
+
+      runHook postInstall
+    '';
+
+  preFixup = ''
+    # makeWrapper defaults to makeBinaryWrapper due to wrapGAppsHook
+    # but we need a shell wrapper specifically for `NIXOS_OZONE_WL`.
+    # Electron is trying to open udev via dlopen()
+    # and for some reason that doesn't seem to be impacted from the rpath.
+    # Adding udev to LD_LIBRARY_PATH fixes that.
+    # Make xdg-open overrideable at runtime.
+    makeShellWrapper $out/share/1password/1password $out/bin/1password \
+      "''${gappsWrapperArgs[@]}" \
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}
+      # Currently half broken on wayland (e.g. no copy functionality)
+      # See: https://github.com/NixOS/nixpkgs/pull/232718#issuecomment-1582123406
+      # Remove this comment when upstream fixes:
+      # https://1password.community/discussion/comment/624011/#Comment_624011
+      #--add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+  '';
+}
diff --git a/pkgs/by-name/_1/_1password-gui/package.nix b/pkgs/by-name/_1/_1password-gui/package.nix
new file mode 100644
index 000000000000..e4a9866ff3f2
--- /dev/null
+++ b/pkgs/by-name/_1/_1password-gui/package.nix
@@ -0,0 +1,63 @@
+{
+  stdenv,
+  callPackage,
+  channel ? "stable",
+  fetchurl,
+  lib,
+  # This is only relevant for Linux, so we need to pass it through
+  polkitPolicyOwners ? [ ],
+}:
+
+let
+  pname = "1password";
+
+  versions = builtins.fromJSON (builtins.readFile ./versions.json);
+  hostOs = if stdenv.hostPlatform.isLinux then "linux" else "darwin";
+  version = versions."${channel}-${hostOs}" or (throw "unknown channel-os ${channel}-${hostOs}");
+
+  sources = builtins.fromJSON (builtins.readFile ./sources.json);
+
+  src = fetchurl {
+    inherit
+      (sources.${channel}.${stdenv.system} or (throw "unsupported system ${stdenv.hostPlatform.system}"))
+      url
+      hash
+      ;
+  };
+
+  meta = {
+    description = "Multi-platform password manager";
+    homepage = "https://1password.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      khaneliman
+      timstott
+      savannidgerinel
+      sebtm
+      bdd
+    ];
+    platforms = builtins.attrNames sources.${channel};
+    mainProgram = "1password";
+  };
+
+in
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+  }
+else
+  callPackage ./linux.nix {
+    inherit
+      pname
+      version
+      src
+      meta
+      polkitPolicyOwners
+      ;
+  }
diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
new file mode 100644
index 000000000000..21a56a04a856
--- /dev/null
+++ b/pkgs/by-name/_1/_1password-gui/sources.json
@@ -0,0 +1,38 @@
+{
+  "stable": {
+    "x86_64-linux": {
+      "url": "https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.10.75.x64.tar.gz",
+      "hash": "sha256-HCVTOWRRCyQK0ZoLyxa2QmDE13ZBkK0rgyNGkBjqJlk="
+    },
+    "aarch64-linux": {
+      "url": "https://downloads.1password.com/linux/tar/stable/aarch64/1password-8.10.75.arm64.tar.gz",
+      "hash": "sha256-2Ro04Ky6rs5NBmcdmVpat0dZsHux2YYQFHqW50AMk8s="
+    },
+    "x86_64-darwin": {
+      "url": "https://downloads.1password.com/mac/1Password-8.10.75-x86_64.zip",
+      "hash": "sha256-ymYDF/4o4MKbqPumIv0+CJAHQH/JL1j+1FYMT8ddQJs="
+    },
+    "aarch64-darwin": {
+      "url": "https://downloads.1password.com/mac/1Password-8.10.75-aarch64.zip",
+      "hash": "sha256-3YRsZPgHzNVkoc41q+RWwrO9Yz8v8Owhcvpn0aQk5Gg="
+    }
+  },
+  "beta": {
+    "x86_64-linux": {
+      "url": "https://downloads.1password.com/linux/tar/beta/x86_64/1password-8.10.76-32.BETA.x64.tar.gz",
+      "hash": "sha256-149kU1CKQ0iLlD6O7jOjrcwwlxMdd5iAm53ILK2mv2o="
+    },
+    "aarch64-linux": {
+      "url": "https://downloads.1password.com/linux/tar/beta/aarch64/1password-8.10.76-32.BETA.arm64.tar.gz",
+      "hash": "sha256-xHurzI8OcooSOCkQlSgtOH1Bgdur2oO1sNwKUOvSckA="
+    },
+    "x86_64-darwin": {
+      "url": "https://downloads.1password.com/mac/1Password-8.10.76-32.BETA-x86_64.zip",
+      "hash": "sha256-LgDl5DLUdn4bSRXrx11QOv0J6VXyns+KQgbU/Y0JxDU="
+    },
+    "aarch64-darwin": {
+      "url": "https://downloads.1password.com/mac/1Password-8.10.76-32.BETA-aarch64.zip",
+      "hash": "sha256-mJFuejGiUKV0PEJF8ajiL3cMRQTRghoaCRyP8afatgY="
+    }
+  }
+}
diff --git a/pkgs/by-name/_1/_1password-gui/update.sh b/pkgs/by-name/_1/_1password-gui/update.sh
new file mode 100755
index 000000000000..1d31ef972f76
--- /dev/null
+++ b/pkgs/by-name/_1/_1password-gui/update.sh
@@ -0,0 +1,84 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p jq gnupg
+#shellcheck shell=bash
+
+set -euo pipefail
+
+cd -- "$(dirname "${BASH_SOURCE[0]}")"
+
+mk_url() {
+  local \
+    base_url="https://downloads.1password.com" \
+    os="$1" \
+    channel="$2" \
+    arch="$3" \
+    version="$4"
+
+  if [[ ${os} == "linux" ]]; then
+    if [[ ${arch} == "x86_64" ]]; then
+      ext="x64.tar.gz"
+    else
+      ext="arm64.tar.gz"
+    fi
+    url="${base_url}/${os}/tar/${channel}/${arch}/1password-${version}.${ext}"
+  else
+    ext="${arch}.zip"
+    url="${base_url}/mac/1Password-${version}-${ext}"
+  fi
+
+  echo "${url}"
+}
+
+cleanup() {
+  if [[ -d ${TMP_GNUPGHOME-} ]]; then
+    rm -r "${TMP_GNUPGHOME}"
+  fi
+
+  if [[ -f ${JSON_HEAP-} ]]; then
+    rm "${JSON_HEAP}"
+  fi
+}
+
+trap cleanup EXIT
+
+# Get channel versions from versions.json
+declare -A versions
+while IFS='=' read -r key value; do
+  versions["${key}"]="${value}"
+done < <(jq -r 'to_entries[] | "\(.key)=\(.value)"' versions.json)
+
+TMP_GNUPGHOME=$(mktemp -dt 1password-gui.gnupghome.XXXXXX)
+export GNUPGHOME="${TMP_GNUPGHOME}"
+gpg --no-default-keyring --keyring trustedkeys.kbx \
+  --keyserver keyserver.ubuntu.com \
+  --receive-keys 3FEF9748469ADBE15DA7CA80AC2D62742012EA22
+
+JSON_HEAP=$(mktemp -t 1password-gui.jsonheap.XXXXXX)
+for channel in stable beta; do
+  for os in linux darwin; do
+    for arch in x86_64 aarch64; do
+      version="${versions[${channel}-${os}]}"
+      url=$(mk_url ${os} ${channel} ${arch} ${version})
+      nix store prefetch-file --json "${url}" | jq "
+        {
+          \"${channel}\": {
+             \"${arch}-${os}\": {
+               \"url\": \"${url}\",
+               \"hash\": .hash,
+               \"storePath\": .storePath
+             }
+           }
+        }" >> "${JSON_HEAP}"
+
+      # For some reason 1Password PGP signs only Linux binaries.
+      if [[ ${os} == "linux" ]]; then
+         gpgv \
+           $(nix store prefetch-file --json "${url}.sig" | jq -r .storePath) \
+           $(jq -r --slurp ".[-1].[].[].storePath" "${JSON_HEAP}")
+      fi
+    done
+  done
+done
+
+# Combine heap of hash+url objects into a single JSON object.
+jq --slurp 'reduce .[] as $x ({}; . * $x) | del (.[].[].storePath)' "${JSON_HEAP}" > sources.json
diff --git a/pkgs/by-name/_1/_1password-gui/versions.json b/pkgs/by-name/_1/_1password-gui/versions.json
new file mode 100644
index 000000000000..e7e7405d7283
--- /dev/null
+++ b/pkgs/by-name/_1/_1password-gui/versions.json
@@ -0,0 +1,6 @@
+{
+  "stable-linux": "8.10.75",
+  "stable-darwin": "8.10.75",
+  "beta-linux":"8.10.76-32.BETA",
+  "beta-darwin": "8.10.76-32.BETA"
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aada23abf900..334b6458b0eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1005,8 +1005,6 @@ with pkgs;
 
   _3llo = callPackage ../tools/misc/3llo { };
 
-  _1password-gui = callPackage ../applications/misc/1password-gui { };
-
   _1password-gui-beta = callPackage ../applications/misc/1password-gui { channel = "beta"; };
 
   _7zz-rar = _7zz.override { enableUnfree = true; };
