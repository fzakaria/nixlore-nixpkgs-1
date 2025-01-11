From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aide-ide: init at 1.96.2.25010
Date: Sat, 11 Jan 2025 03:49:36 +0000
Message-ID: <372824.patch.96315759f2cb@nixpkgs.nixlore.dev>
In-Reply-To: <372824@nixpkgs.nixlore.dev>
References: <372824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372824/commits/96315759f2cb0de260c7b4701371a1750bbfdc91
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aide-ide/package.nix    | 78 +++++++++++++++++++++++++
 pkgs/by-name/ai/aide-ide/update-aide.sh | 40 +++++++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/ai/aide-ide/package.nix
 create mode 100755 pkgs/by-name/ai/aide-ide/update-aide.sh

diff --git a/pkgs/by-name/ai/aide-ide/package.nix b/pkgs/by-name/ai/aide-ide/package.nix
new file mode 100644
index 000000000000..0d88f1f75309
--- /dev/null
+++ b/pkgs/by-name/ai/aide-ide/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchurl,
+  nixosTests,
+  commandLineArgs ? "",
+  useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+
+  plat =
+    {
+      x86_64-linux = "linux-x64";
+      x86_64-darwin = "darwin-x64";
+      aarch64-linux = "linux-arm64";
+      aarch64-darwin = "darwin-arm64";
+      armv7l-linux = "linux-armhf";
+    }
+    .${system} or throwSystem;
+
+  archive_fmt = if stdenv.hostPlatform.isDarwin then "zip" else "tar.gz";
+
+  sha256 =
+    {
+      x86_64-linux = "1p2y9vh286f85nrj5262kfgx6v4z0466f49701pqh6hflqhlwz8w";
+      x86_64-darwin = "03308a6asi4hb1v66n212hz2rrx5giw5j03n2y3j9wnrs4mys8l2";
+      aarch64-linux = "156i2yxccrbsn5vqlzbgn99rf7qwj41wgqsh52qar6mha13s5rl5";
+      aarch64-darwin = "0jn3m0rmy9nv4gvd0ni0jq5dyqqm95i0b2qq6lgmzsdi7q2z36g7";
+      armv7l-linux = "0xpiqd8laswcrhpkw0p60j3hcj29kwsgr2pychsrjasgb3n7cml6";
+    }
+    .${system} or throwSystem;
+
+  sourceRoot = lib.optionalString (!stdenv.hostPlatform.isDarwin) ".";
+in
+callPackage ../../../applications/editors/vscode/generic.nix rec {
+  inherit sourceRoot commandLineArgs useVSCodeRipgrep;
+
+  # Please backport all compatible updates to the stable release.
+  # This is important for the extension ecosystem.
+  version = "1.96.2.25010";
+  pname = "vscodium";
+
+  executableName = "aide";
+  longName = "aide.dev";
+  shortName = "aide";
+
+  src = fetchurl {
+    url = "https://github.com/codestoryai/binaries/releases/download/${version}/Aide-${plat}-${version}.${archive_fmt}";
+    inherit sha256;
+  };
+
+  updateScript = ./update-aide.sh;
+
+  meta = with lib; {
+    description = ''
+      The open-source AI-native IDE
+    '';
+    homepage = "https://aide.dev/";
+    downloadPage = "https://github.com/codestoryai/binaries";
+    license = licenses.agpl3Only;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [
+      ericthemagician
+    ];
+    mainProgram = "aide";
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-linux"
+      "aarch64-darwin"
+      "armv7l-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/ai/aide-ide/update-aide.sh b/pkgs/by-name/ai/aide-ide/update-aide.sh
new file mode 100755
index 000000000000..a0d2c1e2c8a0
--- /dev/null
+++ b/pkgs/by-name/ai/aide-ide/update-aide.sh
@@ -0,0 +1,40 @@
+#! /usr/bin/env nix-shell
+#! nix-shell ../../../applications/editors/vscode/update-shell.nix -i bash
+
+# Update script for the vscode versions and hashes.
+# Usually doesn't need to be called by hand,
+# but is called by a bot: https://github.com/samuela/nixpkgs-upkeep/actions
+# Call it by hand if the bot fails to automatically update the versions.
+
+set -eou pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+if [ ! -f "$ROOT/package.nix" ]; then
+  echo "ERROR: cannot find package.nix in $ROOT"
+  exit 1
+fi
+
+update_aide_ide () {
+  AIDE_VER=$1
+  ARCH=$2
+  ARCH_LONG=$3
+  ARCHIVE_FMT=$4
+  AIDE_URL="https://github.com/codestoryai/binaries/releases/download/${AIDE_VER}/Aide-${ARCH}-${AIDE_VER}.${ARCHIVE_FMT}"
+  AIDE_SHA256=$(nix-prefetch-url ${AIDE_URL})
+  sed -i "s/${ARCH_LONG} = \"[0-9a-zA-Z]\{40,64\}\"/${ARCH_LONG} = \"${AIDE_SHA256}\"/" "$ROOT/package.nix"
+}
+
+# VSCodium
+
+AIDE_VER=$(curl -Ls -w %{url_effective} -o /dev/null https://github.com/codestoryai/binaries/releases/latest | awk -F'/' '{print $NF}')
+sed -i "s/version = \".*\"/version = \"${AIDE_VER}\"/" "$ROOT/package.nix"
+
+update_aide_ide $AIDE_VER linux-x64 x86_64-linux tar.gz
+
+update_aide_ide $AIDE_VER darwin-x64 x86_64-darwin zip
+
+update_aide_ide $AIDE_VER linux-arm64 aarch64-linux tar.gz
+
+update_aide_ide $AIDE_VER darwin-arm64 aarch64-darwin zip
+
+update_aide_ide $AIDE_VER linux-armhf armv7l-linux tar.gz
