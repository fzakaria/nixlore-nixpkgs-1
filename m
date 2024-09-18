From: "Mogeko" <zhengjunyi@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rek2: fix bugs caused by upstream changes
Date: Wed, 18 Sep 2024 08:47:02 +0000
Message-ID: <342757.patch.8690f6f36463@nixpkgs.nixlore.dev>
In-Reply-To: <342757@nixpkgs.nixlore.dev>
References: <342757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342757/commits/8690f6f36463e65b090d79bfc7e21381a839d7cd
X-GitHub-Login: mogeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor the `update-script.sh` file in the rke2 package. The changes include updating the source of the `GITHUB_ACTION_TAG` and modifying the `dockerizedVersion` to use the `RKE2_VERSION` with the '+' replaced by '-'.

Fix #342593
---
 pkgs/applications/networking/cluster/rke2/stable/versions.nix | 2 +-
 pkgs/applications/networking/cluster/rke2/update-script.sh    | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/stable/versions.nix b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
index ee2c9ceebc1f..c8fcbf446de7 100644
--- a/pkgs/applications/networking/cluster/rke2/stable/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
@@ -8,7 +8,7 @@
   etcdVersion = "v3.5.13-k3s1";
   pauseVersion = "3.6";
   ccmVersion = "v1.29.3-build20240515";
-  dockerizedVersion = "v1.30.4-dev.877838a0-dirty";
+  dockerizedVersion = "v1.30.4-rke2r1";
   golangVersion = "go1.22.5";
   eol = "2025-06-28";
 }
diff --git a/pkgs/applications/networking/cluster/rke2/update-script.sh b/pkgs/applications/networking/cluster/rke2/update-script.sh
index 029933b8f802..5124d8c6efc7 100755
--- a/pkgs/applications/networking/cluster/rke2/update-script.sh
+++ b/pkgs/applications/networking/cluster/rke2/update-script.sh
@@ -29,7 +29,7 @@ curl --silent --fail --output ${VERSIONS_SCRIPT} \
         https://raw.githubusercontent.com/rancher/rke2/${RKE2_COMMIT}/scripts/version.sh
 
 set +eu
-DRONE_TAG=${LATEST_TAG_NAME} source ${VERSIONS_SCRIPT}
+GITHUB_ACTION_TAG=${LATEST_TAG_NAME} source ${VERSIONS_SCRIPT}
 set -eu
 
 KUBERNETES_CYCLES=$(echo ${KUBERNETES_VERSION} | grep -Eo "[0-9]+\.[0-9]+")
@@ -50,7 +50,7 @@ cat << EOF > "${WORKDIR}/${CHANNEL_NAME}/versions.nix"
   etcdVersion = "${ETCD_VERSION}";
   pauseVersion = "${PAUSE_VERSION}";
   ccmVersion = "${CCM_VERSION}";
-  dockerizedVersion = "${DOCKERIZED_VERSION}";
+  dockerizedVersion = "${LATEST_TAG_NAME/+/-}";
   golangVersion = "${VERSION_GOLANG}";
   eol = "${KUBERNETES_EOL}";
 }
