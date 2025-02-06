From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] rke2: use minor releas versions instead of channels in update script
Date: Thu, 06 Feb 2025 14:01:05 +0000
Message-ID: <379844.patch.7682f02cce90@nixpkgs.nixlore.dev>
In-Reply-To: <379844@nixpkgs.nixlore.dev>
References: <379844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379844/commits/7682f02cce9095886c49a7db2c1ced131d86c09b
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things done:

- Make the update script expect a minor version instead of a release
channel
- Remove unused variables from update script
- Set aliases for stable and latest releases in update script
- Use yq to create update script output
- Update version documentation
---
 .../networking/cluster/rke2/README.md         | 52 ++++++++++--------
 .../networking/cluster/rke2/builder.nix       |  1 -
 .../networking/cluster/rke2/update-script.sh  | 55 +++++++++----------
 3 files changed, 57 insertions(+), 51 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/README.md b/pkgs/applications/networking/cluster/rke2/README.md
index 342414ad716b..e22ebe904acd 100644
--- a/pkgs/applications/networking/cluster/rke2/README.md
+++ b/pkgs/applications/networking/cluster/rke2/README.md
@@ -1,34 +1,42 @@
 # RKE2 Version
 
-RKE2, Kubernetes, and other clustered software has the property of not being able to update atomically.
-Most software in nixpkgs, like for example bash, can be updated as part of a `nixos-rebuild switch`
-without having to worry about the old and the new bash interacting in some way.
+RKE2, Kubernetes, and other clustered software has the property of not being able to update
+atomically. Most software in nixpkgs, like for example bash, can be updated as part of a
+`nixos-rebuild switch` without having to worry about the old and the new bash interacting in some
+way. RKE2/Kubernetes, on the other hand, is typically run across several machines, and each machine
+is updated independently. As such, different versions of the package and NixOS module must maintain
+compatibility with each other through temporary version skew during updates. The upstream Kubernetes
+project documents this in their
+[version-skew policy](https://kubernetes.io/releases/version-skew-policy/#supported-component-upgrade-order).
+
+Within nixpkgs, we strive to maintain a valid "upgrade path" that does not run afoul of the upstream
+version skew policy.
 
 > [!NOTE]
-> Upgrade the server nodes first, one at a time. Once all servers have been upgraded, you may then upgrade agent nodes.
+> Upgrade the server nodes first, one at a time. Once all servers have been upgraded, you may then
+> upgrade agent nodes.
 
 ## Release Channels
 
-RKE2 has three main release channels, which are: `stable`, `latest` and `testing`.
+RKE2 has two named release channels, i.e. `stable` and `latest`. Additionally, there exists a
+release channel tied to each Kubernetes minor version, e.g. `v1.32`.
 
-The `stable` channel is the default channel and is recommended for production use.
-The `latest` channel is the latest release.
-The `testing` channel is the latest release, including pre-releases.
+Nixpkgs follows active minor version release channels (typically 4 at a time) and sets aliases for
+`rke2_stable` and `rke2_latest` accordingly.
 
-| Channel   | Description                                                                                                                                                                                    |
-| --------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
-| `stable`  | **(Default)** Stable is recommended for production environments. These releases have been through a period of community hardening, and are compatible with the most recent release of Rancher. |
-| `latest`  | Latest is recommended for trying out the latest features. These releases have not yet been through a period of community hardening, and may not be compatible with Rancher.                    |
-| `testing` | The most recent release, including pre-releases.                                                                                                                                               |
+Patch releases should be backported to to the latest stable release branch, however, new minor
+versions are not backported.
 
-Learn more about the [RKE2 release channels](https://docs.rke2.io/upgrade/manual_upgrade).
+For further information visit the
+[RKE2 release channels documentation](https://docs.rke2.io/upgrades/manual_upgrade?_highlight=manua#release-channels).
 
-For an exhaustive and up-to-date list of channels, you can visit the
-[rke2 channel service API](https://update.rke2.io/v1-release/channels).
-For more technical details on how channels work, you can see the [channelserver project](https://github.com/rancher/channelserver).
+## EOL Versions
 
-> [!TIP]
-> When attempting to upgrade to a new version of RKE2,
-> the [Kubernetes version skew policy](https://kubernetes.io/docs/setup/release/version-skew-policy) applies.
-> Ensure that your plan **does not skip intermediate minor versions** when upgrading. Nothing in the upgrade process will
-> protect you against unsupported changes to the Kubernetes version.
+Approximately every 4 months a minor RKE2 version reaches EOL. EOL versions should be removed from
+`nixpkgs-unstable`, preferably by throwing with an explanatory message in
+`pkgs/top-level/aliases.nix`. With stable releases, however, it isn't expected that packages will be
+removed. Instead we set `meta.knownVulnerabilities` for stable EOL packages, like it is also done
+for EOL JDKs, browser engines, Node.js versions, etc.
+
+For further information on the RKE2 lifecycle, see the
+[SUSE Product Support Lifecycle page](https://www.suse.com/lifecycle#rke2).
diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index 31d4d9d3cb36..9e5e02f5b023 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -10,7 +10,6 @@ lib:
   pauseVersion,
   ccmVersion,
   dockerizedVersion,
-  ...
 }:
 
 # Build dependencies
diff --git a/pkgs/applications/networking/cluster/rke2/update-script.sh b/pkgs/applications/networking/cluster/rke2/update-script.sh
index 0c6dcb58b119..f14214369e65 100755
--- a/pkgs/applications/networking/cluster/rke2/update-script.sh
+++ b/pkgs/applications/networking/cluster/rke2/update-script.sh
@@ -4,17 +4,20 @@
 SHELL_FLAGS=$(set +o)
 set -x -eu -o pipefail
 
-CHANNEL_NAME="${1:?Must provide a release channel, like 'stable', as the only argument}"
+MINOR_VERSION="${1:?Must provide a minor version number, like '26', as the only argument}"
 
 WORKDIR=$(cd $(dirname ${BASH_SOURCE[0]}) && pwd -P)
-mkdir --parents --verbose "${WORKDIR}/${CHANNEL_NAME}"
+mkdir --parents --verbose "${WORKDIR}/1_${MINOR_VERSION}"
 
 NIXPKGS_ROOT="$(git rev-parse --show-toplevel)/"
-OLD_VERSION="$(nix-instantiate --eval -E "($NIXPKGS_ROOT. {}).rke2_1_${MINOR_VERSION}.version or \"0\"" | tr -d '"')"
-LATEST_TAG_NAME=$(curl -sS --fail https://update.rke2.io/v1-release/channels | \
-    yq ".data[] | select(.id == \"${CHANNEL_NAME}\") | .latest")
+OLD_VERSION="$(nix-instantiate --eval -E "(import $NIXPKGS_ROOT. {}).rke2_1_${MINOR_VERSION}.version or \"0\"" | tr -d '"')"
 
-RKE2_VERSION=$(echo ${LATEST_TAG_NAME} | sed 's/^v//')
+RELEASE_CHANNEL_DATA=$(curl -sS --fail https://update.rke2.io/v1-release/channels | yq ".data[]")
+LATEST_TAG_NAME=$(yq -p=json "select(.id == \"v1.$MINOR_VERSION\") | .latest" <<< "$RELEASE_CHANNEL_DATA")
+LATEST_RELEASE_VERSION=$(yq -p=json 'select(.id == "latest") | .latest' <<< "$RELEASE_CHANNEL_DATA")
+STABLE_RELEASE_VERSION=$(yq -p=json 'select(.id == "stable") | .latest' <<< "$RELEASE_CHANNEL_DATA")
+
+RKE2_VERSION=${LATEST_TAG_NAME/v/}
 RKE2_COMMIT=$(curl -sS --fail "https://api.github.com/repos/rancher/rke2/git/refs/tags/${LATEST_TAG_NAME}" | yq '.object.sha')
 
 PREFETCH_META=$(nix-prefetch-url --unpack --print-path "https://github.com/rancher/rke2/archive/refs/tags/${LATEST_TAG_NAME}.tar.gz")
@@ -22,6 +25,7 @@ STORE_HASH="$(nix --extra-experimental-features nix-command hash to-sri --type s
 STORE_PATH="${PREFETCH_META##*$'\n'}"
 
 cd ${STORE_PATH}
+# Used in scripts/version.sh
 GITHUB_ACTION_TAG=${LATEST_TAG_NAME}
 DRONE_COMMIT=${RKE2_COMMIT}
 
@@ -33,51 +37,46 @@ ETCD_BUILD=$(grep "images.DefaultEtcdImage" scripts/build-binary | sed 's/.*-\(b
 ETCD_VERSION="${ETCD_VERSION}-${ETCD_BUILD}"
 cd ${WORKDIR}
 
-KUBERNETES_CYCLES=$(echo ${KUBERNETES_VERSION} | grep -Eo "[0-9]+\.[0-9]+")
-KUBERNETES_EOL=$(curl -sS --fail https://endoflife.date/api/kubernetes/${KUBERNETES_CYCLES}.json | yq ".eol")
-
 FAKE_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
 
-cat << EOF > "${WORKDIR}/${CHANNEL_NAME}/versions.nix"
+cat << EOF > "${WORKDIR}/1_${MINOR_VERSION}/versions.nix"
 {
   rke2Version = "${RKE2_VERSION}";
   rke2Commit = "${RKE2_COMMIT}";
   rke2TarballHash = "${STORE_HASH}";
   rke2VendorHash = "${FAKE_HASH}";
-  k8sVersion = "${KUBERNETES_VERSION}";
   k8sImageTag = "${KUBERNETES_IMAGE_TAG}";
   etcdVersion = "${ETCD_VERSION}";
   pauseVersion = "${PAUSE_VERSION}";
   ccmVersion = "${CCM_VERSION}";
   dockerizedVersion = "${DOCKERIZED_VERSION}";
-  golangVersion = "${VERSION_GOLANG}";
-  eol = "${KUBERNETES_EOL}";
 }
 EOF
 
-RKE2_VENDOR_HASH=$(nurl -e "(import $NIXPKGS_ROOT. {}).rke2_${CHANNEL_NAME}.goModules")
-
+RKE2_VENDOR_HASH=$(nurl -e "(import $NIXPKGS_ROOT. {}).rke2_1_${MINOR_VERSION}.goModules")
 if [ -n "${RKE2_VENDOR_HASH:-}" ]; then
-    sed -i "s#${FAKE_HASH}#${RKE2_VENDOR_HASH}#g" ${WORKDIR}/${CHANNEL_NAME}/versions.nix
+    sed -i "s#${FAKE_HASH}#${RKE2_VENDOR_HASH}#g" ${WORKDIR}/1_${MINOR_VERSION}/versions.nix
 else
     echo "Update failed. 'RKE2_VENDOR_HASH' is empty."
     exit 1
 fi
 
+FILES_CHANGED=("${WORKDIR}/1_${MINOR_VERSION}/versions.nix")
+if [ "$LATEST_TAG_NAME" == "$LATEST_RELEASE_VERSION" ]; then
+    sed -ri "s#^(\s*)rke2_latest = .*;\$#\1rke2_latest = rke2_1_${MINOR_VERSION};#" "${WORKDIR}/default.nix"
+    FILES_CHANGED+=("${WORKDIR}/default.nix")
+elif [ "$LATEST_TAG_NAME" == "$STABLE_RELEASE_VERSION" ]; then
+    sed -ri "s#^(\s*)rke2_stable = .*;\$#\1rke2_stable = rke2_1_${MINOR_VERSION};#" "${WORKDIR}/default.nix"
+    FILES_CHANGED+=("${WORKDIR}/default.nix")
+fi
+
 # Implement commit
 # See: https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript-commit
-cat << EOF
-[
-  {
-    "attrPath": "rke2_${CHANNEL_NAME}",
-    "oldVersion": "${OLD_VERSION}",
-    "newVersion": "${RKE2_VERSION}",
-    "files": [
-      "${WORKDIR}/${CHANNEL_NAME}/versions.nix"
-    ]
-  }
-]
-EOF
+attr_path="rke2_1_${MINOR_VERSION}" \
+    old_version="${OLD_VERSION}" \
+    new_version="${RKE2_VERSION}" \
+    files=[$(printf '"%s",' "${FILES_CHANGED[@]}")] \
+    yq --null-input -o=json '[{"attrPath": strenv(attr_path), "oldVersion": strenv(old_version), "newVersion": strenv(new_version), "files": env(files)}]'
 
 set +x
 eval "$SHELL_FLAGS"
