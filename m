From: "Jennifer Zhou" <jennifer@jezh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nebius: init at 0.12.64
Date: Wed, 28 May 2025 03:50:13 +0000
Message-ID: <411625.patch.6cefe36cee3f@nixpkgs.nixlore.dev>
In-Reply-To: <411625@nixpkgs.nixlore.dev>
References: <411625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411625/commits/6cefe36cee3f6eb9aa84cb060fee83706c94db2d
X-GitHub-Login: jennifgcrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command line interface for Nebius cloud platform.
---
 pkgs/by-name/ne/nebius/package.nix | 89 ++++++++++++++++++++++++++++++
 pkgs/by-name/ne/nebius/update.sh   |  7 +++
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/ne/nebius/package.nix
 create mode 100755 pkgs/by-name/ne/nebius/update.sh

diff --git a/pkgs/by-name/ne/nebius/package.nix b/pkgs/by-name/ne/nebius/package.nix
new file mode 100644
index 000000000000..8c96a1007bf5
--- /dev/null
+++ b/pkgs/by-name/ne/nebius/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeBinaryWrapper,
+  installShellFiles,
+  buildPackages,
+  withShellCompletions ? stdenv.hostPlatform.emulatorAvailable buildPackages,
+  # tests
+  testers,
+}:
+let
+  version = "0.12.64";
+
+  sources = {
+    x86_64-linux = {
+      url = "https://storage.eu-north1.nebius.cloud/cli/release/${version}/linux/x86_64/nebius";
+      hash = "sha256-vqubl8lmRgSecLYUJyGyJuu3i61N5OJyIVUSt2G0STk=";
+    };
+    aarch64-linux = {
+      url = "https://storage.eu-north1.nebius.cloud/cli/release/${version}/linux/arm64/nebius";
+      hash = "sha256-A3w+mt5nwkIENv0ScwwVq+n0YJoMxhuQWWdcIvAfcQ8=";
+    };
+    aarch64-darwin = {
+      url = "https://storage.eu-north1.nebius.cloud/cli/release/${version}/darwin/arm64/nebius";
+      hash = "sha256-Wtc964BjFk2rQ5CNDIGbQpvHouZzXQ7KzlbdG2ovX1k=";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit version;
+
+  pname = "nebius";
+
+  src = fetchurl sources.${stdenv.hostPlatform.system};
+
+  dontUnpack = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
+
+  emulator = lib.optionalString (
+    withShellCompletions && !stdenv.buildPlatform.canExecute stdenv.hostPlatform
+  ) (stdenv.hostPlatform.emulator buildPackages);
+
+  installPhase =
+    ''
+      runHook preInstall
+      mkdir -p -- "$out/bin"
+      cp -- "$src" "$out/bin/nebius"
+      chmod +x -- "$out/bin/nebius"
+    ''
+    + lib.optionalString withShellCompletions ''
+      for shell in bash zsh; do
+        ''${emulator:+"$emulator"} "$out/bin/nebius" completion $shell >nebius.$shell
+        installShellCompletion nebius.$shell
+      done
+    ''
+    + ''
+      runHook postInstall
+    '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "nebius version";
+    };
+  };
+
+  meta = {
+    description = "Command line interface for Nebius cloud platform";
+    homepage = "https://nebius.com/";
+    changelog = "https://docs.nebius.com/cli/release-notes";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ jennifgcrl ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    mainProgram = "nebius";
+  };
+})
diff --git a/pkgs/by-name/ne/nebius/update.sh b/pkgs/by-name/ne/nebius/update.sh
new file mode 100755
index 000000000000..43d86a4431c0
--- /dev/null
+++ b/pkgs/by-name/ne/nebius/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -p bash curl jq nix-update cacert git
+set -euo pipefail
+
+new_version="$(curl -s "https://storage.eu-north1.nebius.cloud/cli/release/stable")"
+nix-update nebius --version "$new_version"
+
