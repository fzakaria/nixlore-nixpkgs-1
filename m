From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] castopod: move to by-name
Date: Thu, 21 Nov 2024 08:48:36 +0000
Message-ID: <357828.patch.2b331f344cca@nixpkgs.nixlore.dev>
In-Reply-To: <357828@nixpkgs.nixlore.dev>
References: <357828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357828/commits/2b331f344cca4c5460ea8d3844ea608754479148
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/castopod/default.nix | 56 ------------
 pkgs/applications/audio/castopod/update.sh   | 89 --------------------
 pkgs/by-name/ca/castopod/package.nix         | 56 ++++++++++++
 pkgs/by-name/ca/castopod/update.sh           | 89 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 5 files changed, 145 insertions(+), 147 deletions(-)
 delete mode 100644 pkgs/applications/audio/castopod/default.nix
 delete mode 100755 pkgs/applications/audio/castopod/update.sh
 create mode 100644 pkgs/by-name/ca/castopod/package.nix
 create mode 100755 pkgs/by-name/ca/castopod/update.sh

diff --git a/pkgs/applications/audio/castopod/default.nix b/pkgs/applications/audio/castopod/default.nix
deleted file mode 100644
index 3f098c365344..000000000000
--- a/pkgs/applications/audio/castopod/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ stdenv
-, fetchurl
-, ffmpeg-headless
-, lib
-, nixosTests
-, dataDir ? "/var/lib/castopod"
-}:
-stdenv.mkDerivation {
-  pname = "castopod";
-  version = "1.11.0";
-
-  src = fetchurl {
-    url = "https://code.castopod.org/adaures/castopod/uploads/0f1fbf6eb849b208e26b53d930b9e22f/castopod-1.11.0.tar.gz";
-    sha256 = "09l4q8v809jnvgx9vpa1fyjhgqdbbrwkyk591kx5k1gg935rmgnx";
-  };
-
-  dontBuild = true;
-  dontFixup = true;
-
-  postPatch = ''
-    # not configurable at runtime unfortunately:
-    substituteInPlace app/Config/Paths.php \
-      --replace "__DIR__ . '/../../writable'" "'${dataDir}/writable'"
-
-    substituteInPlace modules/Admin/Controllers/DashboardController.php \
-      --replace "disk_total_space('./')" "disk_total_space('${dataDir}')"
-
-    # configuration file must be writable, place it to ${dataDir}
-    substituteInPlace modules/Install/Controllers/InstallController.php \
-      --replace "ROOTPATH" "'${dataDir}/'"
-    substituteInPlace public/index.php spark \
-      --replace "DotEnv(ROOTPATH)" "DotEnv('${dataDir}')"
-
-    # ffmpeg is required for Video Clips feature
-    substituteInPlace modules/MediaClipper/VideoClipper.php \
-      --replace "ffmpeg" "${ffmpeg-headless}/bin/ffmpeg"
-    substituteInPlace modules/Admin/Controllers/VideoClipsController.php \
-      --replace "which ffmpeg" "echo ${ffmpeg-headless}/bin/ffmpeg"
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/castopod
-    cp -r . $out/share/castopod
-  '';
-
-  passthru.tests.castopod = nixosTests.castopod;
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    description = "Open-source hosting platform made for podcasters who want to engage and interact with their audience";
-    homepage = "https://castopod.org";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ alexoundos ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/applications/audio/castopod/update.sh b/pkgs/applications/audio/castopod/update.sh
deleted file mode 100755
index 742788dc8ddf..000000000000
--- a/pkgs/applications/audio/castopod/update.sh
+++ /dev/null
@@ -1,89 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p curl jq
-set -euo pipefail
-
-nixpkgs="$(git rev-parse --show-toplevel)"
-castopod_nix="$nixpkgs/pkgs/applications/audio/castopod/default.nix"
-
-# https://www.meetup.com/api/guide/#p02-querying-section
-query='
-query allReleases($fullPath: ID!, $first: Int, $last: Int, $before: String, $after: String, $sort: ReleaseSort) {
-  project(fullPath: $fullPath) {
-    id
-    releases(
-      first: $first
-      last: $last
-      before: $before
-      after: $after
-      sort: $sort
-    ) {
-      nodes {
-        ...Release
-        __typename
-      }
-      __typename
-    }
-    __typename
-  }
-}
-
-fragment Release on Release {
-  id
-  name
-  tagName
-  releasedAt
-  createdAt
-  upcomingRelease
-  historicalRelease
-  assets {
-    links {
-      nodes {
-        id
-        name
-        url
-        directAssetUrl
-        linkType
-        __typename
-      }
-      __typename
-    }
-    __typename
-  }
-  __typename
-}
-'
-variables='{
-  "fullPath": "adaures/castopod",
-  "first": 1,
-  "sort": "RELEASED_AT_DESC"
-}'
-
-post=$(cat <<EOF
-{"query": "$(echo $query)", "variables": $(echo $variables)}
-EOF
-)
-
-json="$(curl -s -X POST https://code.castopod.org/api/graphql \
-  -H 'Content-Type: application/json' \
-  -d "$post")"
-
-echo "$json"
-TAG=$(echo $json | jq -r '.data.project.releases.nodes[].tagName')
-ASSET_URL=$(echo $json | jq -r '.data.project.releases.nodes[].assets.links.nodes[].url' | grep .tar.gz$)
-
-CURRENT_VERSION=$(nix eval -f "$nixpkgs" --raw castopod.version)
-VERSION=${TAG:1}
-
-if [[ "$CURRENT_VERSION" == "$VERSION" ]]; then
-  echo "castopod is up-to-date: ${CURRENT_VERSION}"
-  exit 0
-fi
-
-SHA256=$(nix-prefetch-url "$ASSET_URL")
-
-URL=$(echo $ASSET_URL | sed -e 's/[\/&]/\\&/g')
-
-sed -e "s/version =.*;/version = \"$VERSION\";/g" \
-    -e "s/url =.*;/url = \"$URL\";/g" \
-    -e "s/sha256 =.*;/sha256 = \"$SHA256\";/g" \
-    -i "$castopod_nix"
diff --git a/pkgs/by-name/ca/castopod/package.nix b/pkgs/by-name/ca/castopod/package.nix
new file mode 100644
index 000000000000..3f098c365344
--- /dev/null
+++ b/pkgs/by-name/ca/castopod/package.nix
@@ -0,0 +1,56 @@
+{ stdenv
+, fetchurl
+, ffmpeg-headless
+, lib
+, nixosTests
+, dataDir ? "/var/lib/castopod"
+}:
+stdenv.mkDerivation {
+  pname = "castopod";
+  version = "1.11.0";
+
+  src = fetchurl {
+    url = "https://code.castopod.org/adaures/castopod/uploads/0f1fbf6eb849b208e26b53d930b9e22f/castopod-1.11.0.tar.gz";
+    sha256 = "09l4q8v809jnvgx9vpa1fyjhgqdbbrwkyk591kx5k1gg935rmgnx";
+  };
+
+  dontBuild = true;
+  dontFixup = true;
+
+  postPatch = ''
+    # not configurable at runtime unfortunately:
+    substituteInPlace app/Config/Paths.php \
+      --replace "__DIR__ . '/../../writable'" "'${dataDir}/writable'"
+
+    substituteInPlace modules/Admin/Controllers/DashboardController.php \
+      --replace "disk_total_space('./')" "disk_total_space('${dataDir}')"
+
+    # configuration file must be writable, place it to ${dataDir}
+    substituteInPlace modules/Install/Controllers/InstallController.php \
+      --replace "ROOTPATH" "'${dataDir}/'"
+    substituteInPlace public/index.php spark \
+      --replace "DotEnv(ROOTPATH)" "DotEnv('${dataDir}')"
+
+    # ffmpeg is required for Video Clips feature
+    substituteInPlace modules/MediaClipper/VideoClipper.php \
+      --replace "ffmpeg" "${ffmpeg-headless}/bin/ffmpeg"
+    substituteInPlace modules/Admin/Controllers/VideoClipsController.php \
+      --replace "which ffmpeg" "echo ${ffmpeg-headless}/bin/ffmpeg"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/castopod
+    cp -r . $out/share/castopod
+  '';
+
+  passthru.tests.castopod = nixosTests.castopod;
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "Open-source hosting platform made for podcasters who want to engage and interact with their audience";
+    homepage = "https://castopod.org";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ alexoundos ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/ca/castopod/update.sh b/pkgs/by-name/ca/castopod/update.sh
new file mode 100755
index 000000000000..742788dc8ddf
--- /dev/null
+++ b/pkgs/by-name/ca/castopod/update.sh
@@ -0,0 +1,89 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p curl jq
+set -euo pipefail
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+castopod_nix="$nixpkgs/pkgs/applications/audio/castopod/default.nix"
+
+# https://www.meetup.com/api/guide/#p02-querying-section
+query='
+query allReleases($fullPath: ID!, $first: Int, $last: Int, $before: String, $after: String, $sort: ReleaseSort) {
+  project(fullPath: $fullPath) {
+    id
+    releases(
+      first: $first
+      last: $last
+      before: $before
+      after: $after
+      sort: $sort
+    ) {
+      nodes {
+        ...Release
+        __typename
+      }
+      __typename
+    }
+    __typename
+  }
+}
+
+fragment Release on Release {
+  id
+  name
+  tagName
+  releasedAt
+  createdAt
+  upcomingRelease
+  historicalRelease
+  assets {
+    links {
+      nodes {
+        id
+        name
+        url
+        directAssetUrl
+        linkType
+        __typename
+      }
+      __typename
+    }
+    __typename
+  }
+  __typename
+}
+'
+variables='{
+  "fullPath": "adaures/castopod",
+  "first": 1,
+  "sort": "RELEASED_AT_DESC"
+}'
+
+post=$(cat <<EOF
+{"query": "$(echo $query)", "variables": $(echo $variables)}
+EOF
+)
+
+json="$(curl -s -X POST https://code.castopod.org/api/graphql \
+  -H 'Content-Type: application/json' \
+  -d "$post")"
+
+echo "$json"
+TAG=$(echo $json | jq -r '.data.project.releases.nodes[].tagName')
+ASSET_URL=$(echo $json | jq -r '.data.project.releases.nodes[].assets.links.nodes[].url' | grep .tar.gz$)
+
+CURRENT_VERSION=$(nix eval -f "$nixpkgs" --raw castopod.version)
+VERSION=${TAG:1}
+
+if [[ "$CURRENT_VERSION" == "$VERSION" ]]; then
+  echo "castopod is up-to-date: ${CURRENT_VERSION}"
+  exit 0
+fi
+
+SHA256=$(nix-prefetch-url "$ASSET_URL")
+
+URL=$(echo $ASSET_URL | sed -e 's/[\/&]/\\&/g')
+
+sed -e "s/version =.*;/version = \"$VERSION\";/g" \
+    -e "s/url =.*;/url = \"$URL\";/g" \
+    -e "s/sha256 =.*;/sha256 = \"$SHA256\";/g" \
+    -i "$castopod_nix"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42d6011dfb91..23cb13f8f5e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1772,8 +1772,6 @@ with pkgs;
   buildbotPackages = recurseIntoAttrs (python3.pkgs.callPackage ../development/tools/continuous-integration/buildbot { });
   inherit (buildbotPackages) buildbot buildbot-ui buildbot-full buildbot-plugins buildbot-worker;
 
-  castopod = callPackage ../applications/audio/castopod { };
-
   certipy = with python3Packages; toPythonApplication certipy-ad;
 
   catcli = python3Packages.callPackage ../tools/filesystems/catcli { };
