From: "nanoyaki" <hanakretzer@nanoyaki.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] suwayomi-webui: init at 20260509.01
Date: Sun, 04 May 2025 19:03:08 +0000
Message-ID: <404187.patch.594027099fa3@nixpkgs.nixlore.dev>
In-Reply-To: <404187@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187/commits/594027099fa338d420bb9a7c2b9f1aa4ba6cdad1
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/suwayomi-webui/package.nix   | 92 ++++++++++++++++++++
 pkgs/by-name/su/suwayomi-webui/update-rev.sh | 17 ++++
 2 files changed, 109 insertions(+)
 create mode 100644 pkgs/by-name/su/suwayomi-webui/package.nix
 create mode 100755 pkgs/by-name/su/suwayomi-webui/update-rev.sh

diff --git a/pkgs/by-name/su/suwayomi-webui/package.nix b/pkgs/by-name/su/suwayomi-webui/package.nix
new file mode 100644
index 000000000000..ce79c6bb1087
--- /dev/null
+++ b/pkgs/by-name/su/suwayomi-webui/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  nodejs_24,
+  husky,
+  tsx,
+  _experimental-update-script-combinators,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "suwayomi-webui";
+  version = "20260509.01";
+  revision = "3147";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Suwayomi";
+    repo = "Suwayomi-WebUI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CA3ttZRgUF8ISfpYyFePvP9vx17a0+ls0Bqz211qHzs=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-GAvK4ESkbWSsCbMeC0vOekGGbzaj2X8MVhFiLk/sAV8=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+
+    nodejs_24
+    husky
+    tsx
+  ];
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail "project" "suwayomi-webui"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline setup-env-files
+
+    node node_modules/vite/bin/vite.js build
+
+    echo "r${finalAttrs.revision}" > build/revision
+    yarn --offline build-md5
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/suwayomi-server
+    cp -a build $out/share/suwayomi-webui
+    mv buildZip/md5sum $out/share/suwayomi-server
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script { })
+    [
+      ./update-rev.sh
+      "./pkgs/by-name/su/suwayomi-webui"
+    ]
+  ];
+
+  meta = {
+    description = "The default client for Suwayomi-Server";
+    homepage = "https://github.com/Suwayomi/Suwayomi-WebUI";
+    downloadPage = "https://github.com/Suwayomi/Suwayomi-WebUI/releases/";
+    changelog = "https://github.com/Suwayomi/Suwayomi-WebUI/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    inherit (nodejs_24.meta) platforms;
+    maintainers = with lib.maintainers; [
+      nanoyaki
+      ratcornu
+    ];
+  };
+})
diff --git a/pkgs/by-name/su/suwayomi-webui/update-rev.sh b/pkgs/by-name/su/suwayomi-webui/update-rev.sh
new file mode 100755
index 000000000000..5196c159ff97
--- /dev/null
+++ b/pkgs/by-name/su/suwayomi-webui/update-rev.sh
@@ -0,0 +1,17 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gnused
+
+set -euo pipefail
+
+TAG="$(grep -oP 'version = "\K[\d\.]+' "$1/package.nix")"
+
+COMMIT_SHA="$(
+  curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/Suwayomi/Suwayomi-WebUI/git/ref/tags/v$TAG" \
+    | jq -r .object.sha
+)"
+REVISION="$(
+  curl -I -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} 'https://api.github.com/repos/Suwayomi/Suwayomi-WebUI/commits?per_page=1&sha='"$COMMIT_SHA" \
+    | sed -n 's/.*"next".*page=\([0-9]*\).*"last".*/\1/p'
+)"
+
+sed -i 's/revision = "[0-9]\+"/revision = "'"$REVISION"'"/' "$1/package.nix"
