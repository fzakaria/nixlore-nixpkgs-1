From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] rke2: fix old version in update script
Date: Thu, 06 Feb 2025 14:01:04 +0000
Message-ID: <379844.patch.b9396298b41f@nixpkgs.nixlore.dev>
In-Reply-To: <379844@nixpkgs.nixlore.dev>
References: <379844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379844/commits/b9396298b41fc2f0467436c23808c95e8005d7fb
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Get the old version and use it in the update script, instead of using an
unbound variable.
---
 .../networking/cluster/rke2/update-script.sh             | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/update-script.sh b/pkgs/applications/networking/cluster/rke2/update-script.sh
index 14965a066140..0c6dcb58b119 100755
--- a/pkgs/applications/networking/cluster/rke2/update-script.sh
+++ b/pkgs/applications/networking/cluster/rke2/update-script.sh
@@ -9,6 +9,8 @@ CHANNEL_NAME="${1:?Must provide a release channel, like 'stable', as the only ar
 WORKDIR=$(cd $(dirname ${BASH_SOURCE[0]}) && pwd -P)
 mkdir --parents --verbose "${WORKDIR}/${CHANNEL_NAME}"
 
+NIXPKGS_ROOT="$(git rev-parse --show-toplevel)/"
+OLD_VERSION="$(nix-instantiate --eval -E "($NIXPKGS_ROOT. {}).rke2_1_${MINOR_VERSION}.version or \"0\"" | tr -d '"')"
 LATEST_TAG_NAME=$(curl -sS --fail https://update.rke2.io/v1-release/channels | \
     yq ".data[] | select(.id == \"${CHANNEL_NAME}\") | .latest")
 
@@ -53,9 +55,7 @@ cat << EOF > "${WORKDIR}/${CHANNEL_NAME}/versions.nix"
 }
 EOF
 
-set +e
-RKE2_VENDOR_HASH=$(nurl -e "(import $(git rev-parse --show-toplevel) {}).rke2_${CHANNEL_NAME}.goModules")
-set -e
+RKE2_VENDOR_HASH=$(nurl -e "(import $NIXPKGS_ROOT. {}).rke2_${CHANNEL_NAME}.goModules")
 
 if [ -n "${RKE2_VENDOR_HASH:-}" ]; then
     sed -i "s#${FAKE_HASH}#${RKE2_VENDOR_HASH}#g" ${WORKDIR}/${CHANNEL_NAME}/versions.nix
@@ -66,12 +66,11 @@ fi
 
 # Implement commit
 # See: https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript-commit
-set +u
 cat << EOF
 [
   {
     "attrPath": "rke2_${CHANNEL_NAME}",
-    "oldVersion": "${UPDATE_NIX_OLD_VERSION}",
+    "oldVersion": "${OLD_VERSION}",
     "newVersion": "${RKE2_VERSION}",
     "files": [
       "${WORKDIR}/${CHANNEL_NAME}/versions.nix"
