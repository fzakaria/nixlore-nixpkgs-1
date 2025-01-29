From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode: rework update script
Date: Wed, 29 Jan 2025 19:38:54 +0000
Message-ID: <377798.patch.e227f2cc219a@nixpkgs.nixlore.dev>
In-Reply-To: <377798@nixpkgs.nixlore.dev>
References: <377798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377798/commits/e227f2cc219aeaa65c5df6f02f87f23183544746
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix updating from the proper url we will be actually fetching from and
handle insider versions.
---
 .../editors/vscode/update-vscode.sh           | 64 ++++++++++++-------
 1 file changed, 42 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
index d1df522f4024..9d89f2ebcbbc 100755
--- a/pkgs/applications/editors/vscode/update-vscode.sh
+++ b/pkgs/applications/editors/vscode/update-vscode.sh
@@ -10,44 +10,64 @@ set -eou pipefail
 
 ROOT="$(dirname "$(readlink -f "$0")")"
 if [ ! -f "$ROOT/vscode.nix" ]; then
-  echo "ERROR: cannot find vscode.nix in $ROOT"
-  exit 1
+    echo "ERROR: cannot find vscode.nix in $ROOT"
+    exit 1
 fi
 
 # VSCode
 
-VSCODE_VER=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/releases/latest | jq --raw-output .tag_name)
-sed -i "s/version = \".*\"/version = \"${VSCODE_VER}\"/" "$ROOT/vscode.nix"
+VSCODE_VER=$(curl --fail --silent https://update.code.visualstudio.com/api/releases/stable | jq --raw-output .[0])
+VSCODE_INSIDER_VER=$(curl --fail --silent https://update.code.visualstudio.com/api/releases/insider | jq --raw-output .[0])
+sed -i "s/stableVersion = \".*\"/stableVersion = \"${VSCODE_VER}\"/" "$ROOT/vscode.nix"
+sed -i "s/insiderVersion = \".*\"/insiderVersion = \"${VSCODE_INSIDER_VER}\"/" "$ROOT/vscode.nix"
 
 TEMP_FOLDER=$(mktemp -d)
 
 VSCODE_X64_LINUX_URL="https://update.code.visualstudio.com/${VSCODE_VER}/linux-x64/stable"
 
 # Split output by newlines into Bash array
-readarray -t VSCODE_X64_LINUX <<< $(nix-prefetch-url --print-path ${VSCODE_X64_LINUX_URL})
+readarray -t VSCODE_X64_LINUX <<<"$(nix-prefetch-url --print-path "$VSCODE_X64_LINUX_URL")"
 
-sed -i "s/x86_64-linux = \".\{52\}\"/x86_64-linux = \"${VSCODE_X64_LINUX[0]}\"/" "$ROOT/vscode.nix"
-
-tar xf ${VSCODE_X64_LINUX[1]} -C $TEMP_FOLDER
-VSCODE_COMMIT=$(jq --raw-output .commit $TEMP_FOLDER/VSCode-linux-x64/resources/app/product.json)
+tar xf "${VSCODE_X64_LINUX[1]}" -C "$TEMP_FOLDER"
+VSCODE_COMMIT=$(jq --raw-output .commit "$TEMP_FOLDER"/VSCode-linux-x64/resources/app/product.json)
 sed -i "s/rev = \".\{40\}\"/rev = \"${VSCODE_COMMIT}\"/" "$ROOT/vscode.nix"
 
 SERVER_X64_LINUX_URL="https://update.code.visualstudio.com/commit:${VSCODE_COMMIT}/server-linux-x64/stable"
-SERVER_X64_LINUX_SHA256=$(nix-prefetch-url ${SERVER_X64_LINUX_URL})
+SERVER_X64_LINUX_SHA256=$(nix-prefetch-url "$SERVER_X64_LINUX_URL")
 sed -i "s/sha256 = \".\{51,52\}\"/sha256 = \"${SERVER_X64_LINUX_SHA256}\"/" "$ROOT/vscode.nix"
 
-VSCODE_X64_DARWIN_URL="https://update.code.visualstudio.com/${VSCODE_VER}/darwin/stable"
-VSCODE_X64_DARWIN_SHA256=$(nix-prefetch-url ${VSCODE_X64_DARWIN_URL})
-sed -i "s/x86_64-darwin = \".\{52\}\"/x86_64-darwin = \"${VSCODE_X64_DARWIN_SHA256}\"/" "$ROOT/vscode.nix"
+update_platform_hashes() {
+    local channel=$1
+    local version=$2
+
+    # Linux x86
+    VSCODE_X86_LINUX_URL="https://update.code.visualstudio.com/${version}/linux-x64/${channel}"
+    VSCODE_X86_LINUX_SHA256=$(nix-prefetch-url "$VSCODE_X86_LINUX_URL")
+    sed -i "s/${channel}\.x86_64-linux = \".\{52\}\"/${channel}.x86_64-linux = \"${VSCODE_X86_LINUX_SHA256}\"/" "$ROOT/vscode.nix"
+
+    # Darwin x64
+    VSCODE_X64_DARWIN_URL="https://update.code.visualstudio.com/${version}/darwin/${channel}"
+    VSCODE_X64_DARWIN_SHA256=$(nix-prefetch-url "$VSCODE_X64_DARWIN_URL")
+    sed -i "s/${channel}\.x86_64-darwin = \".\{52\}\"/${channel}.x86_64-darwin = \"${VSCODE_X64_DARWIN_SHA256}\"/" "$ROOT/vscode.nix"
+
+    # Linux ARM64
+    VSCODE_AARCH64_LINUX_URL="https://update.code.visualstudio.com/${version}/linux-arm64/${channel}"
+    VSCODE_AARCH64_LINUX_SHA256=$(nix-prefetch-url "$VSCODE_AARCH64_LINUX_URL")
+    sed -i "s/${channel}\.aarch64-linux = \".\{52\}\"/${channel}.aarch64-linux = \"${VSCODE_AARCH64_LINUX_SHA256}\"/" "$ROOT/vscode.nix"
+
+    # Darwin ARM64
+    VSCODE_AARCH64_DARWIN_URL="https://update.code.visualstudio.com/${version}/darwin-arm64/${channel}"
+    VSCODE_AARCH64_DARWIN_SHA256=$(nix-prefetch-url "$VSCODE_AARCH64_DARWIN_URL")
+    sed -i "s/${channel}\.aarch64-darwin = \".\{52\}\"/${channel}.aarch64-darwin = \"${VSCODE_AARCH64_DARWIN_SHA256}\"/" "$ROOT/vscode.nix"
 
-VSCODE_AARCH64_LINUX_URL="https://update.code.visualstudio.com/${VSCODE_VER}/linux-arm64/stable"
-VSCODE_AARCH64_LINUX_SHA256=$(nix-prefetch-url ${VSCODE_AARCH64_LINUX_URL})
-sed -i "s/aarch64-linux = \".\{52\}\"/aarch64-linux = \"${VSCODE_AARCH64_LINUX_SHA256}\"/" "$ROOT/vscode.nix"
+    # Linux ARMHF
+    VSCODE_ARMV7L_LINUX_URL="https://update.code.visualstudio.com/${version}/linux-armhf/${channel}"
+    VSCODE_ARMV7L_LINUX_SHA256=$(nix-prefetch-url "$VSCODE_ARMV7L_LINUX_URL")
+    sed -i "s/${channel}\.armv7l-linux = \".\{52\}\"/${channel}.armv7l-linux = \"${VSCODE_ARMV7L_LINUX_SHA256}\"/" "$ROOT/vscode.nix"
+}
 
-VSCODE_AARCH64_DARWIN_URL="https://update.code.visualstudio.com/${VSCODE_VER}/darwin-arm64/stable"
-VSCODE_AARCH64_DARWIN_SHA256=$(nix-prefetch-url ${VSCODE_AARCH64_DARWIN_URL})
-sed -i "s/aarch64-darwin = \".\{52\}\"/aarch64-darwin = \"${VSCODE_AARCH64_DARWIN_SHA256}\"/" "$ROOT/vscode.nix"
+# Update stable hashes
+update_platform_hashes "stable" "$VSCODE_VER"
 
-VSCODE_ARMV7L_LINUX_URL="https://update.code.visualstudio.com/${VSCODE_VER}/linux-armhf/stable"
-VSCODE_ARMV7L_LINUX_SHA256=$(nix-prefetch-url ${VSCODE_ARMV7L_LINUX_URL})
-sed -i "s/armv7l-linux = \".\{52\}\"/armv7l-linux = \"${VSCODE_ARMV7L_LINUX_SHA256}\"/" "$ROOT/vscode.nix"
+# Update insiders hashes
+update_platform_hashes "insider" "$VSCODE_INSIDER_VER"
