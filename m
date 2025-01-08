From: "Kilian Braun" <hello@kilianbraun.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] diversion-cli: init at 0.7.195
Date: Wed, 08 Jan 2025 18:37:58 +0000
Message-ID: <372202.patch.d7c516c65392@nixpkgs.nixlore.dev>
In-Reply-To: <372202@nixpkgs.nixlore.dev>
References: <372202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372202/commits/d7c516c653924db063a5e4c029885fca0dee8919
X-GitHub-Login: kggx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diversion-cli/package.nix | 52 +++++++++++++++++++++++
 pkgs/by-name/di/diversion-cli/update.sh   | 17 ++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/di/diversion-cli/package.nix
 create mode 100755 pkgs/by-name/di/diversion-cli/update.sh

diff --git a/pkgs/by-name/di/diversion-cli/package.nix b/pkgs/by-name/di/diversion-cli/package.nix
new file mode 100644
index 000000000000..532168a50551
--- /dev/null
+++ b/pkgs/by-name/di/diversion-cli/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  nix-update-script,
+}:
+let
+  srcs = {
+    "x86_64-linux" = {
+      url = "https://archive.org/download/diversion-cli/dv_linux_x86_64_0-7-195";
+      sha256 = "15fDNp4isdgmMkL6g+LVC90S6FItoT29X3cCIqtbxLc=";
+    };
+
+  };
+in
+stdenv.mkDerivation {
+  pname = "diversion-cli";
+  version = "0.7.195";
+  src =
+    assert lib.assertMsg (builtins.hasAttr stdenv.hostPlatform.system srcs)
+      "Diversion CLI is not available for ${stdenv.hostPlatform.system}";
+    fetchurl {
+      url = srcs.${stdenv.hostPlatform.system}.url;
+      sha256 = srcs.${stdenv.hostPlatform.system}.sha256;
+    };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/bin"
+    install -D $src $out/bin/dv
+    runHook postInstall
+  '';
+
+  # nix-shell maintainers/scripts/update.nix --argstr package diversion-cli
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "Official CLI to work with Diversion repositories";
+    homepage = "https://diversion.dev";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    mainProgram = "dv";
+    platforms = builtins.attrNames srcs;
+    maintainers = with maintainers; [
+      kggx
+    ];
+  };
+}
diff --git a/pkgs/by-name/di/diversion-cli/update.sh b/pkgs/by-name/di/diversion-cli/update.sh
new file mode 100755
index 000000000000..8ce3b561e2c1
--- /dev/null
+++ b/pkgs/by-name/di/diversion-cli/update.sh
@@ -0,0 +1,17 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -eu -o pipefail
+
+# Get linux version
+OS=$(uname -s| tr '[:upper:]' '[:lower:]')
+ARCH=$(uname -m| tr '[:upper:]' '[:lower:]')
+
+curl -#L "https://dv-binaries.s3.us-east-2.amazonaws.com/linux_x86_64/dv" --output "./dv"
+chmod a+x ./dv
+
+new_version="$(./dv --version | grep -oP '(\d+\.)?(\d+\.)?(\*|\d+).*')"
+
+update-source-version diversion-cli "$new_version"
+
+rm ./dv
