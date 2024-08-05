From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perplixica: init at 1.10.0-rc2
Date: Mon, 05 Aug 2024 09:33:24 +0000
Message-ID: <332442.patch.88d40d1d0b37@nixpkgs.nixlore.dev>
In-Reply-To: <332442@nixpkgs.nixlore.dev>
References: <332442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332442/commits/88d40d1d0b37f47737198c854773acf9c7972ca2
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perplexica/package.json |  53 +++++++++++++
 pkgs/by-name/pe/perplexica/package.nix  | 100 ++++++++++++++++++++++++
 pkgs/by-name/pe/perplexica/pin.json     |   5 ++
 pkgs/by-name/pe/perplexica/update.sh    |  42 ++++++++++
 4 files changed, 200 insertions(+)
 create mode 100644 pkgs/by-name/pe/perplexica/package.json
 create mode 100644 pkgs/by-name/pe/perplexica/package.nix
 create mode 100644 pkgs/by-name/pe/perplexica/pin.json
 create mode 100755 pkgs/by-name/pe/perplexica/update.sh

diff --git a/pkgs/by-name/pe/perplexica/package.json b/pkgs/by-name/pe/perplexica/package.json
new file mode 100644
index 000000000000..3fce442f8af1
--- /dev/null
+++ b/pkgs/by-name/pe/perplexica/package.json
@@ -0,0 +1,53 @@
+{
+  "name": "perplexica-backend",
+  "version": "1.10.0-rc2",
+  "license": "MIT",
+  "author": "ItzCrazyKns",
+  "scripts": {
+    "start": "npm run db:push && node dist/app.js",
+    "build": "tsc",
+    "dev": "nodemon --ignore uploads/ src/app.ts ",
+    "db:push": "drizzle-kit push sqlite",
+    "format": "prettier . --check",
+    "format:write": "prettier . --write"
+  },
+  "devDependencies": {
+    "@types/better-sqlite3": "^7.6.10",
+    "@types/cors": "^2.8.17",
+    "@types/express": "^4.17.21",
+    "@types/html-to-text": "^9.0.4",
+    "@types/multer": "^1.4.12",
+    "@types/pdf-parse": "^1.1.4",
+    "@types/readable-stream": "^4.0.11",
+    "@types/ws": "^8.5.12",
+    "drizzle-kit": "^0.22.7",
+    "nodemon": "^3.1.0",
+    "prettier": "^3.2.5",
+    "ts-node": "^10.9.2",
+    "typescript": "^5.4.3"
+  },
+  "dependencies": {
+    "@iarna/toml": "^2.2.5",
+    "@langchain/anthropic": "^0.2.3",
+    "@langchain/community": "^0.2.16",
+    "@langchain/openai": "^0.0.25",
+    "@langchain/google-genai": "^0.0.23",
+    "@xenova/transformers": "^2.17.1",
+    "axios": "^1.6.8",
+    "better-sqlite3": "^11.0.0",
+    "compute-cosine-similarity": "^1.1.0",
+    "compute-dot": "^1.1.0",
+    "cors": "^2.8.5",
+    "dotenv": "^16.4.5",
+    "drizzle-orm": "^0.31.2",
+    "express": "^4.19.2",
+    "html-to-text": "^9.0.5",
+    "langchain": "^0.1.30",
+    "mammoth": "^1.8.0",
+    "multer": "^1.4.5-lts.1",
+    "pdf-parse": "^1.1.1",
+    "winston": "^3.13.0",
+    "ws": "^8.17.1",
+    "zod": "^3.22.4"
+  }
+}
diff --git a/pkgs/by-name/pe/perplexica/package.nix b/pkgs/by-name/pe/perplexica/package.nix
new file mode 100644
index 000000000000..8f92498f02a2
--- /dev/null
+++ b/pkgs/by-name/pe/perplexica/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  mkYarnPackage,
+  fetchYarnDeps,
+  fetchFromGitHub,
+  makeWrapper,
+  nodejs_22,
+  patchelf,
+  srcOnly,
+  python3,
+  removeReferencesTo,
+  stdenv,
+  cctools,
+}:
+
+let
+  pin = lib.importJSON ./pin.json;
+  version = pin.version;
+  pname = "perplexica-backend";
+  nodeSources = srcOnly nodejs_22;
+
+  src = fetchFromGitHub {
+    owner = "ItzCrazyKns";
+    repo = "Perplexica";
+    rev = "v${version}";
+    hash = pin.srcHash;
+  };
+
+  passthru = {
+    nodeAppDir = "libexec/${pname}/deps/${pname}";
+    updateScript = ./update.sh;
+  };
+in
+mkYarnPackage {
+  inherit
+    version
+    pname
+    src
+    passthru
+    ;
+
+  packageJSON = ./package.json;
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    sha256 = pin.yarnSha256;
+  };
+
+  nodejs = nodejs_22;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline build
+
+    runHook postBuild
+  '';
+
+  pkgConfig = {
+    better-sqlite3 = {
+      nativeBuildInputs = [
+        python3
+        patchelf
+        nodejs_22
+      ] ++ lib.optionals stdenv.isDarwin [ cctools ];
+      postInstall = ''
+        # build native sqlite bindings
+        npm run build-release --offline --nodedir="${nodeSources}"
+        find build -type f -exec \
+          ${removeReferencesTo}/bin/remove-references-to \
+          -t "${nodeSources}" {} \;
+      '';
+    };
+  };
+
+  doCheck = false;
+
+  postInstall = ''
+    OUT_JS_DIR="$out/${passthru.nodeAppDir}/dist"
+
+    # server wrapper
+    makeWrapper '${nodejs_22}/bin/node' "$out/bin/${pname}" \
+      --add-flags "$OUT_JS_DIR/app.js"
+  '';
+
+  # don't generate the dist tarball
+  doDist = false;
+
+  meta = {
+    description = "Perplexica is an AI-powered search engine. It is an Open source alternative to Perplexity AI";
+    homepage = "https://github.com/ItzCrazyKns/Perplexica";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
+    platforms = lib.platforms.all;
+    mainProgram = pname;
+  };
+}
diff --git a/pkgs/by-name/pe/perplexica/pin.json b/pkgs/by-name/pe/perplexica/pin.json
new file mode 100644
index 000000000000..520a2968a76e
--- /dev/null
+++ b/pkgs/by-name/pe/perplexica/pin.json
@@ -0,0 +1,5 @@
+{
+  "version": "1.10.0",
+  "srcHash": "sha256-VGTB1Od1NL8/WRN3ZqgY7sB2OMTl8/BscV/dMPQCIVM=",
+  "yarnSha256": "0srmp8dvssf76inlkz7j2qc4x4ayh10k06xgi6vkdnzfi3w936pb"
+}
diff --git a/pkgs/by-name/pe/perplexica/update.sh b/pkgs/by-name/pe/perplexica/update.sh
new file mode 100755
index 000000000000..a2e1c77a9af1
--- /dev/null
+++ b/pkgs/by-name/pe/perplexica/update.sh
@@ -0,0 +1,42 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=../../../.. -i bash -p nix curl jq prefetch-yarn-deps nix-prefetch-github
+
+ORG="ItzCrazyKns"
+PROJ="Perplexica"
+
+if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then
+  echo "Regenerates packaging data for $PROJ."
+  echo "Usage: $0 [git release tag]"
+  exit 1
+fi
+
+tag="$1"
+
+set -euox pipefail
+
+if [ -z "$tag" ]; then
+  tag="$(
+    curl "https://api.github.com/repos/$ORG/$PROJ/releases?per_page=1" |
+    jq -r '.[0].tag_name'
+  )"
+fi
+
+src="https://raw.githubusercontent.com/$ORG/$PROJ/$tag"
+src_hash=$(nix-prefetch-github $ORG $PROJ --rev ${tag} | jq -r .hash)
+
+tmpdir=$(mktemp -d)
+trap 'rm -rf "$tmpdir"' EXIT
+
+pushd $tmpdir
+curl -O "$src/yarn.lock"
+yarn_sha256=$(prefetch-yarn-deps yarn.lock)
+popd
+
+curl -O "$src/package.json"
+cat > pin.json << EOF
+{
+  "version": "$(echo $tag | grep -P '(\d|\.)+' -o)",
+  "srcHash": "$src_hash",
+  "yarnSha256": "$yarn_sha256"
+}
+EOF
