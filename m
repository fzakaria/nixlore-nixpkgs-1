From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mozillavpn: migrate to by-name
Date: Sat, 28 Sep 2024 13:50:15 +0000
Message-ID: <345105.patch.3b41010afa7d@nixpkgs.nixlore.dev>
In-Reply-To: <345105@nixpkgs.nixlore.dev>
References: <345105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345105/commits/3b41010afa7d48971b0eda2aa3b61679156c0162
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 3969be13bf993566643d707d9825d83ecfb52bea)
---
 pkgs/by-name/mo/mozillavpn/package.nix       | 119 +++++++++++++++++++
 pkgs/tools/networking/mozillavpn/default.nix | 119 -------------------
 pkgs/top-level/all-packages.nix              |   2 -
 3 files changed, 119 insertions(+), 121 deletions(-)
 create mode 100644 pkgs/by-name/mo/mozillavpn/package.nix
 delete mode 100644 pkgs/tools/networking/mozillavpn/default.nix

diff --git a/pkgs/by-name/mo/mozillavpn/package.nix b/pkgs/by-name/mo/mozillavpn/package.nix
new file mode 100644
index 000000000000..ed83d7cf4a81
--- /dev/null
+++ b/pkgs/by-name/mo/mozillavpn/package.nix
@@ -0,0 +1,119 @@
+{
+  buildGoModule,
+  cargo,
+  cmake,
+  fetchFromGitHub,
+  fetchpatch,
+  go,
+  lib,
+  libcap,
+  libgcrypt,
+  libgpg-error,
+  libsecret,
+  pkg-config,
+  polkit,
+  python3,
+  qt6,
+  rustPlatform,
+  rustc,
+  stdenv,
+  wireguard-tools,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mozillavpn";
+  version = "2.23.1";
+  src = fetchFromGitHub {
+    owner = "mozilla-mobile";
+    repo = "mozilla-vpn-client";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-NQM1ZII9owD9ek/Leo6WRfvNybZ5pUjDgvQGXQBrD+0=";
+  };
+  patches = [
+    # Update cargo deps for "time"
+    (fetchpatch {
+      url = "https://github.com/mozilla-mobile/mozilla-vpn-client/commit/31d5799a30fc02067ad31d86b6ef63294bb3c3b8.patch";
+      hash = "sha256-ECrIcfhhSuvbqQ/ExPdFkQ6b9Q767lhUKmwPdDz7yxI=";
+    })
+  ];
+
+  netfilterGoModules =
+    (buildGoModule {
+      inherit (finalAttrs)
+        pname
+        version
+        src
+        patches
+        ;
+      modRoot = "linux/netfilter";
+      vendorHash = "sha256-Cmo0wnl0z5r1paaEf1MhCPbInWeoMhGjnxCxGh0cyO8=";
+    }).goModules;
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit (finalAttrs) src patches;
+    hash = "sha256-JIe6FQL0xm6FYYGoIwwnOxq21sC1y8xPsr8tYPF0Mzo=";
+  };
+
+  buildInputs = [
+    libcap
+    libgcrypt
+    libgpg-error
+    libsecret
+    qt6.qt5compat
+    qt6.qtbase
+    qt6.qtnetworkauth
+    qt6.qtsvg
+    qt6.qtwayland
+    qt6.qtwebsockets
+  ];
+  nativeBuildInputs = [
+    cargo
+    cmake
+    go
+    pkg-config
+    python3
+    python3.pkgs.glean-parser
+    python3.pkgs.pyyaml
+    python3.pkgs.setuptools
+    qt6.qttools
+    qt6.wrapQtAppsHook
+    rustPlatform.cargoSetupHook
+    rustc
+  ];
+
+  postPatch = ''
+    substituteInPlace src/cmake/linux.cmake \
+      --replace '/etc/xdg/autostart' "$out/etc/xdg/autostart" \
+      --replace '/usr/share/dbus-1' "$out/share/dbus-1" \
+      --replace '${"$"}{SYSTEMD_UNIT_DIR}' "$out/lib/systemd/system"
+
+    substituteInPlace extension/CMakeLists.txt \
+      --replace '/etc' "$out/etc"
+
+    ln -s '${finalAttrs.netfilterGoModules}' linux/netfilter/vendor
+  '';
+
+  cmakeFlags = [
+    "-DQT_LCONVERT_EXECUTABLE=${qt6.qttools.dev}/bin/lconvert"
+    "-DQT_LUPDATE_EXECUTABLE=${qt6.qttools.dev}/bin/lupdate"
+    "-DQT_LRELEASE_EXECUTABLE=${qt6.qttools.dev}/bin/lrelease"
+  ];
+  dontFixCmake = true;
+
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ wireguard-tools ])
+  ];
+
+  meta = {
+    description = "Client for the Mozilla VPN service";
+    mainProgram = "mozillavpn";
+    homepage = "https://vpn.mozilla.org/";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ andersk ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/tools/networking/mozillavpn/default.nix b/pkgs/tools/networking/mozillavpn/default.nix
deleted file mode 100644
index ed83d7cf4a81..000000000000
--- a/pkgs/tools/networking/mozillavpn/default.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  buildGoModule,
-  cargo,
-  cmake,
-  fetchFromGitHub,
-  fetchpatch,
-  go,
-  lib,
-  libcap,
-  libgcrypt,
-  libgpg-error,
-  libsecret,
-  pkg-config,
-  polkit,
-  python3,
-  qt6,
-  rustPlatform,
-  rustc,
-  stdenv,
-  wireguard-tools,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mozillavpn";
-  version = "2.23.1";
-  src = fetchFromGitHub {
-    owner = "mozilla-mobile";
-    repo = "mozilla-vpn-client";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-NQM1ZII9owD9ek/Leo6WRfvNybZ5pUjDgvQGXQBrD+0=";
-  };
-  patches = [
-    # Update cargo deps for "time"
-    (fetchpatch {
-      url = "https://github.com/mozilla-mobile/mozilla-vpn-client/commit/31d5799a30fc02067ad31d86b6ef63294bb3c3b8.patch";
-      hash = "sha256-ECrIcfhhSuvbqQ/ExPdFkQ6b9Q767lhUKmwPdDz7yxI=";
-    })
-  ];
-
-  netfilterGoModules =
-    (buildGoModule {
-      inherit (finalAttrs)
-        pname
-        version
-        src
-        patches
-        ;
-      modRoot = "linux/netfilter";
-      vendorHash = "sha256-Cmo0wnl0z5r1paaEf1MhCPbInWeoMhGjnxCxGh0cyO8=";
-    }).goModules;
-
-  cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit (finalAttrs) src patches;
-    hash = "sha256-JIe6FQL0xm6FYYGoIwwnOxq21sC1y8xPsr8tYPF0Mzo=";
-  };
-
-  buildInputs = [
-    libcap
-    libgcrypt
-    libgpg-error
-    libsecret
-    qt6.qt5compat
-    qt6.qtbase
-    qt6.qtnetworkauth
-    qt6.qtsvg
-    qt6.qtwayland
-    qt6.qtwebsockets
-  ];
-  nativeBuildInputs = [
-    cargo
-    cmake
-    go
-    pkg-config
-    python3
-    python3.pkgs.glean-parser
-    python3.pkgs.pyyaml
-    python3.pkgs.setuptools
-    qt6.qttools
-    qt6.wrapQtAppsHook
-    rustPlatform.cargoSetupHook
-    rustc
-  ];
-
-  postPatch = ''
-    substituteInPlace src/cmake/linux.cmake \
-      --replace '/etc/xdg/autostart' "$out/etc/xdg/autostart" \
-      --replace '/usr/share/dbus-1' "$out/share/dbus-1" \
-      --replace '${"$"}{SYSTEMD_UNIT_DIR}' "$out/lib/systemd/system"
-
-    substituteInPlace extension/CMakeLists.txt \
-      --replace '/etc' "$out/etc"
-
-    ln -s '${finalAttrs.netfilterGoModules}' linux/netfilter/vendor
-  '';
-
-  cmakeFlags = [
-    "-DQT_LCONVERT_EXECUTABLE=${qt6.qttools.dev}/bin/lconvert"
-    "-DQT_LUPDATE_EXECUTABLE=${qt6.qttools.dev}/bin/lupdate"
-    "-DQT_LRELEASE_EXECUTABLE=${qt6.qttools.dev}/bin/lrelease"
-  ];
-  dontFixCmake = true;
-
-  qtWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ wireguard-tools ])
-  ];
-
-  meta = {
-    description = "Client for the Mozilla VPN service";
-    mainProgram = "mozillavpn";
-    homepage = "https://vpn.mozilla.org/";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ andersk ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bafa2809f583..910d81529773 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7526,8 +7526,6 @@ with pkgs;
 
   mcrcon = callPackage ../tools/networking/mcrcon { };
 
-  mozillavpn = callPackage ../tools/networking/mozillavpn { };
-
   mozwire = callPackage ../tools/networking/mozwire {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   };
