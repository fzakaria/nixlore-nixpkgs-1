From: "Yury Shvedov" <mestofel13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroveil: init at 0-unstable-2025-05-28
Date: Sun, 22 Jun 2025 17:58:21 +0000
Message-ID: <419051.patch.53e30139537e@nixpkgs.nixlore.dev>
In-Reply-To: <419051@nixpkgs.nixlore.dev>
References: <419051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419051/commits/53e30139537e100d76a5b1a14b3e2275947eedfc
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vulkan layer to replace shaders or roundtrip them to workaround driver
bugs. This compiles package and produce an init script.

The init script puts the layer's json to right place and reference to
hacks file to local/share path. So launch option may looks like
`PYROVEIL=1
PYROVEIL_CONFIG=$HOME/.local/share/pyroveil/hacks/monster-hunter-wilds-nv/pyroveil.json`

Change-Id: I2b8d042b74e9bf0ff559ec0400a1665b7fe8807b
---
 pkgs/by-name/py/pyroveil/init.sh     | 14 +++++++++
 pkgs/by-name/py/pyroveil/package.nix | 47 ++++++++++++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/py/pyroveil/init.sh
 create mode 100644 pkgs/by-name/py/pyroveil/package.nix

diff --git a/pkgs/by-name/py/pyroveil/init.sh b/pkgs/by-name/py/pyroveil/init.sh
new file mode 100644
index 000000000000..e3c56def60dc
--- /dev/null
+++ b/pkgs/by-name/py/pyroveil/init.sh
@@ -0,0 +1,14 @@
+#!/bin/sh
+
+if [ -z "${pyroveil_package_path:-}" ]; then
+  echo "No pyroveil_package_path variable set" >&2
+  exit
+fi
+
+mkdir -p "$HOME/.local/share/"
+cp -r --no-preserve=mode,ownership \
+  "$pyroveil_package_path/share/vulkan/implicit_layer.d/VkLayer_pyroveil_64.json" \
+  "$HOME/.local/share/vulkan/implicit_layer.d/"
+
+rm -f "$HOME/.local/share/pyroveil"
+ln -sf "$pyroveil_package_path/share/pyroveil" "$HOME/.local/share/"
diff --git a/pkgs/by-name/py/pyroveil/package.nix b/pkgs/by-name/py/pyroveil/package.nix
new file mode 100644
index 000000000000..8d42d821ad5d
--- /dev/null
+++ b/pkgs/by-name/py/pyroveil/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  python3,
+  makeWrapper,
+}:
+stdenv.mkDerivation (final: {
+  pname = "pyroveil";
+  version = "0-unstable-2025-06-24";
+
+  src = fetchFromGitHub {
+    owner = "HansKristian-Work";
+    repo = "pyroveil";
+    rev = "6b8adb0b0ed2cbdbd8c69e848280890a041bc7dc";
+    fetchSubmodules = true;
+    hash = "sha256-G5scUXWrDcLXouWOrHfl4vUIl6baQIOHNFQRgXL7UVg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python3
+    makeWrapper
+  ];
+
+  postInstall = ''
+    mkdir -p "$out/share/pyroveil"
+    cp -r ../hacks "$out/share/pyroveil"
+    install -D '${./init.sh}' "$out/bin/pyroveil-init"
+
+    wrapProgram "$out/bin/pyroveil-init" \
+      --inherit-argv0 \
+      --set-default pyroveil_package_path "$out"
+  '';
+
+  meta = {
+    description = "Vulkan layer to replace shaders or roundtrip them to workaround driver bugs";
+    homepage = "https://github.com/HansKristian-Work/pyroveil";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ shved ];
+    mainProgram = "pyroveil-init";
+  };
+})
