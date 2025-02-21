From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] matrix-appservice-slack: move out of matrix-synapse package
Date: Fri, 21 Feb 2025 16:48:25 +0000
Message-ID: <383989.patch.c1ecf9fb83f0@nixpkgs.nixlore.dev>
In-Reply-To: <383989@nixpkgs.nixlore.dev>
References: <383989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383989/commits/c1ecf9fb83f0953fa09cdee8ca9834073ec905b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3be0734c12f6d9db75944835c50dd0c8eb2973d7)
---
 .../ma/matrix-appservice-slack/package.json   | 96 +++++++++++++++++++
 .../ma/matrix-appservice-slack/package.nix    | 63 ++++++++++++
 .../ma/matrix-appservice-slack/pin.json       |  5 +
 .../ma/matrix-appservice-slack/update.sh      | 36 +++++++
 .../matrix-appservice-slack/default.nix       | 61 ------------
 .../matrix-appservice-slack/package.json      | 96 -------------------
 .../matrix-appservice-slack/pin.json          |  5 -
 .../matrix-appservice-slack/update.sh         | 36 -------
 pkgs/top-level/all-packages.nix               |  4 -
 9 files changed, 200 insertions(+), 202 deletions(-)
 create mode 100644 pkgs/by-name/ma/matrix-appservice-slack/package.json
 create mode 100644 pkgs/by-name/ma/matrix-appservice-slack/package.nix
 create mode 100644 pkgs/by-name/ma/matrix-appservice-slack/pin.json
 create mode 100755 pkgs/by-name/ma/matrix-appservice-slack/update.sh
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-slack/package.json
 delete mode 100644 pkgs/servers/matrix-synapse/matrix-appservice-slack/pin.json
 delete mode 100755 pkgs/servers/matrix-synapse/matrix-appservice-slack/update.sh

diff --git a/pkgs/by-name/ma/matrix-appservice-slack/package.json b/pkgs/by-name/ma/matrix-appservice-slack/package.json
new file mode 100644
index 000000000000..d4a27436aea1
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-appservice-slack/package.json
@@ -0,0 +1,96 @@
+{
+  "name": "matrix-appservice-slack",
+  "version": "2.1.2",
+  "description": "A Matrix <--> Slack bridge",
+  "engines": {
+    "node": ">=16 <=18"
+  },
+  "main": "app.js",
+  "scripts": {
+    "prepare": "yarn build",
+    "start": "node ./lib/app.js",
+    "build": "yarn build:app && yarn build:widget",
+    "build:app": "tsc --build",
+    "build:widget": "vite build --config widget/vite.config.ts",
+    "test": "yarn test:unit && yarn test:integration",
+    "test:unit": "mocha --require ts-node/register --recursive tests/unit/*.ts",
+    "test:integration": "mocha --exit --reporter list --ui bdd --require ts-node/register --recursive tests/integration/*.ts",
+    "test:postgres": "SLACKBRIDGE_TEST_ENABLEPG=yes mocha --reporter list --ui bdd --require ts-node/register --recursive tests/integration/PgDatastoreTest.ts",
+    "lint": "eslint -c .eslintrc.js ./src && eslint -c ./widget/.eslintrc.js 'widget/src/**/*.{ts,tsx}'"
+  },
+  "repository": {
+    "type": "git",
+    "url": "git+https://github.com/matrix-org/matrix-appservice-slack.git"
+  },
+  "keywords": [
+    "matrix-org",
+    "slack"
+  ],
+  "author": "Matrix.org",
+  "license": "Apache-2.0",
+  "bugs": {
+    "url": "https://github.com/matrix-org/matrix-appservice-slack/issues"
+  },
+  "homepage": "https://github.com/matrix-org/matrix-appservice-slack#readme",
+  "dependencies": {
+    "@alloc/quick-lru": "^5.2.0",
+    "@slack/logger": "^3.0.0",
+    "@slack/rtm-api": "^6.0.0",
+    "@slack/web-api": "^6.7.2",
+    "Slackdown": "git+https://Half-Shot@github.com/half-shot/slackdown.git",
+    "ajv": "^8.12.0",
+    "axios": "^0.27.2",
+    "classnames": "^2.3.2",
+    "escape-string-regexp": "^4.0.0",
+    "https-proxy-agent": "^5.0.1",
+    "matrix-appservice-bridge": "^8.1.2",
+    "matrix-widget-api": "^1.1.1",
+    "minimist": "^1.2.6",
+    "nedb": "^1.8.0",
+    "node-emoji": "^1.10.0",
+    "nunjucks": "^3.2.4",
+    "p-queue": "^6.0.0",
+    "pg-promise": "^10.11.1",
+    "randomstring": "^1.2.1",
+    "react": "^18.2.0",
+    "react-dom": "^18.2.0",
+    "url-join": "^5.0.0",
+    "uuid": "^8.3.2",
+    "yargs": "17.5.1"
+  },
+  "devDependencies": {
+    "@tailwindcss/forms": "^0.5.3",
+    "@tsconfig/node16": "^1.0.3",
+    "@types/chai": "^4.2.21",
+    "@types/js-yaml": "^4.0.2",
+    "@types/mocha": "^9.1.1",
+    "@types/nedb": "^1.8.12",
+    "@types/node": "^18.6.1",
+    "@types/node-emoji": "^1.8.1",
+    "@types/nunjucks": "^3.1.5",
+    "@types/randomstring": "^1.1.7",
+    "@types/react": "^18.0.27",
+    "@types/react-dom": "^18.0.10",
+    "@types/uuid": "^8.3.1",
+    "@types/yargs": "17.0.10",
+    "@typescript-eslint/eslint-plugin": "^5.0.0",
+    "@typescript-eslint/parser": "^5.50.0",
+    "@vitejs/plugin-react": "^3.1.0",
+    "autoprefixer": "^10.4.13",
+    "chai": "^4.3.4",
+    "eslint": "^8.20.0",
+    "eslint-plugin-jsdoc": "^39.3.3",
+    "eslint-plugin-prefer-arrow": "^1.2.3",
+    "eslint-plugin-react": "^7.32.2",
+    "eslint-plugin-react-hooks": "^4.6.0",
+    "js-yaml": "^4.1.0",
+    "mocha": "^10.0.0",
+    "postcss": "^8.4.21",
+    "prom-client": "^14.0.1",
+    "source-map-support": "^0.5.19",
+    "tailwindcss": "^3.2.4",
+    "ts-node": "^10.1.0",
+    "typescript": "^4.4.3",
+    "vite": "^4.1.1"
+  }
+}
diff --git a/pkgs/by-name/ma/matrix-appservice-slack/package.nix b/pkgs/by-name/ma/matrix-appservice-slack/package.nix
new file mode 100644
index 000000000000..c4f5f168e2e0
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-appservice-slack/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  makeWrapper,
+  matrix-sdk-crypto-nodejs-0_1_0-beta_3,
+  mkYarnPackage,
+  nodejs_18,
+}:
+
+let
+  data = lib.importJSON ./pin.json;
+  matrix-sdk-crypto-nodejs = matrix-sdk-crypto-nodejs-0_1_0-beta_3;
+  nodejs = nodejs_18;
+in
+mkYarnPackage rec {
+  inherit nodejs;
+
+  pname = "matrix-appservice-slack";
+  version = data.version;
+
+  packageJSON = ./package.json;
+  src = fetchFromGitHub {
+    owner = "matrix-org";
+    repo = "matrix-appservice-slack";
+    rev = data.version;
+    hash = data.srcHash;
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = src + "/yarn.lock";
+    sha256 = data.yarnHash;
+  };
+  packageResolutions = {
+    "@matrix-org/matrix-sdk-crypto-nodejs" =
+      "${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildPhase = ''
+    runHook preBuild
+    yarn run build
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    makeWrapper '${nodejs}/bin/node' "$out/bin/matrix-appservice-slack" --add-flags \
+        "$out/libexec/matrix-appservice-slack/deps/matrix-appservice-slack/lib/app.js"
+  '';
+
+  doDist = false;
+
+  meta = with lib; {
+    description = "Matrix <--> Slack bridge";
+    mainProgram = "matrix-appservice-slack";
+    maintainers = with maintainers; [
+      beardhatcode
+      chvp
+    ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/by-name/ma/matrix-appservice-slack/pin.json b/pkgs/by-name/ma/matrix-appservice-slack/pin.json
new file mode 100644
index 000000000000..3adfcbabae62
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-appservice-slack/pin.json
@@ -0,0 +1,5 @@
+{
+  "version": "2.1.2",
+  "srcHash": "sha256-e9k+5xvgHkVt/fKAr0XhYjbEzHYwdGRdqiPWWbT0T5M=",
+  "yarnHash": "0266rrfx0fnrhn64ivy4iygf6nl5vc5i08j6h72k2zrh3rg203kz"
+}
diff --git a/pkgs/by-name/ma/matrix-appservice-slack/update.sh b/pkgs/by-name/ma/matrix-appservice-slack/update.sh
new file mode 100755
index 000000000000..dc3bab3311f2
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-appservice-slack/update.sh
@@ -0,0 +1,36 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=../../../../ -i bash -p nix curl jq prefetch-yarn-deps nix-prefetch-github nix-prefetch-git
+
+if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then
+  echo "Regenerates packaging data for matrix-appservice-slack."
+  echo "Usage: $0 [git release tag]"
+  exit 1
+fi
+
+version="$1"
+
+set -euo pipefail
+
+if [ -z "$version" ]; then
+  version="$(curl "https://api.github.com/repos/matrix-org/matrix-appservice-slack/releases?per_page=1" | jq -r '.[0].tag_name')"
+fi
+
+src="https://raw.githubusercontent.com/matrix-org/matrix-appservice-slack/$version"
+src_hash=$(nix-prefetch-github matrix-org matrix-appservice-slack --rev ${version} | jq -r .hash)
+
+tmpdir=$(mktemp -d)
+trap 'rm -rf "$tmpdir"' EXIT
+
+pushd $tmpdir
+curl -O "$src/yarn.lock"
+yarn_hash=$(prefetch-yarn-deps yarn.lock)
+popd
+
+curl -O "$src/package.json"
+cat > pin.json << EOF
+{
+  "version": "$version",
+  "srcHash": "$src_hash",
+  "yarnHash": "$yarn_hash"
+}
+EOF
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
deleted file mode 100644
index 1407bda88886..000000000000
--- a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  makeWrapper,
-  matrix-sdk-crypto-nodejs,
-  mkYarnPackage,
-  nodejs,
-}:
-
-let
-  data = lib.importJSON ./pin.json;
-in
-mkYarnPackage rec {
-  inherit nodejs;
-
-  pname = "matrix-appservice-slack";
-  version = data.version;
-
-  packageJSON = ./package.json;
-  src = fetchFromGitHub {
-    owner = "matrix-org";
-    repo = "matrix-appservice-slack";
-    rev = data.version;
-    hash = data.srcHash;
-  };
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = src + "/yarn.lock";
-    sha256 = data.yarnHash;
-  };
-  packageResolutions = {
-    "@matrix-org/matrix-sdk-crypto-nodejs" =
-      "${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildPhase = ''
-    runHook preBuild
-    yarn run build
-    runHook postBuild
-  '';
-
-  postInstall = ''
-    makeWrapper '${nodejs}/bin/node' "$out/bin/matrix-appservice-slack" --add-flags \
-        "$out/libexec/matrix-appservice-slack/deps/matrix-appservice-slack/lib/app.js"
-  '';
-
-  doDist = false;
-
-  meta = with lib; {
-    description = "Matrix <--> Slack bridge";
-    mainProgram = "matrix-appservice-slack";
-    maintainers = with maintainers; [
-      beardhatcode
-      chvp
-    ];
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/package.json b/pkgs/servers/matrix-synapse/matrix-appservice-slack/package.json
deleted file mode 100644
index d4a27436aea1..000000000000
--- a/pkgs/servers/matrix-synapse/matrix-appservice-slack/package.json
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  "name": "matrix-appservice-slack",
-  "version": "2.1.2",
-  "description": "A Matrix <--> Slack bridge",
-  "engines": {
-    "node": ">=16 <=18"
-  },
-  "main": "app.js",
-  "scripts": {
-    "prepare": "yarn build",
-    "start": "node ./lib/app.js",
-    "build": "yarn build:app && yarn build:widget",
-    "build:app": "tsc --build",
-    "build:widget": "vite build --config widget/vite.config.ts",
-    "test": "yarn test:unit && yarn test:integration",
-    "test:unit": "mocha --require ts-node/register --recursive tests/unit/*.ts",
-    "test:integration": "mocha --exit --reporter list --ui bdd --require ts-node/register --recursive tests/integration/*.ts",
-    "test:postgres": "SLACKBRIDGE_TEST_ENABLEPG=yes mocha --reporter list --ui bdd --require ts-node/register --recursive tests/integration/PgDatastoreTest.ts",
-    "lint": "eslint -c .eslintrc.js ./src && eslint -c ./widget/.eslintrc.js 'widget/src/**/*.{ts,tsx}'"
-  },
-  "repository": {
-    "type": "git",
-    "url": "git+https://github.com/matrix-org/matrix-appservice-slack.git"
-  },
-  "keywords": [
-    "matrix-org",
-    "slack"
-  ],
-  "author": "Matrix.org",
-  "license": "Apache-2.0",
-  "bugs": {
-    "url": "https://github.com/matrix-org/matrix-appservice-slack/issues"
-  },
-  "homepage": "https://github.com/matrix-org/matrix-appservice-slack#readme",
-  "dependencies": {
-    "@alloc/quick-lru": "^5.2.0",
-    "@slack/logger": "^3.0.0",
-    "@slack/rtm-api": "^6.0.0",
-    "@slack/web-api": "^6.7.2",
-    "Slackdown": "git+https://Half-Shot@github.com/half-shot/slackdown.git",
-    "ajv": "^8.12.0",
-    "axios": "^0.27.2",
-    "classnames": "^2.3.2",
-    "escape-string-regexp": "^4.0.0",
-    "https-proxy-agent": "^5.0.1",
-    "matrix-appservice-bridge": "^8.1.2",
-    "matrix-widget-api": "^1.1.1",
-    "minimist": "^1.2.6",
-    "nedb": "^1.8.0",
-    "node-emoji": "^1.10.0",
-    "nunjucks": "^3.2.4",
-    "p-queue": "^6.0.0",
-    "pg-promise": "^10.11.1",
-    "randomstring": "^1.2.1",
-    "react": "^18.2.0",
-    "react-dom": "^18.2.0",
-    "url-join": "^5.0.0",
-    "uuid": "^8.3.2",
-    "yargs": "17.5.1"
-  },
-  "devDependencies": {
-    "@tailwindcss/forms": "^0.5.3",
-    "@tsconfig/node16": "^1.0.3",
-    "@types/chai": "^4.2.21",
-    "@types/js-yaml": "^4.0.2",
-    "@types/mocha": "^9.1.1",
-    "@types/nedb": "^1.8.12",
-    "@types/node": "^18.6.1",
-    "@types/node-emoji": "^1.8.1",
-    "@types/nunjucks": "^3.1.5",
-    "@types/randomstring": "^1.1.7",
-    "@types/react": "^18.0.27",
-    "@types/react-dom": "^18.0.10",
-    "@types/uuid": "^8.3.1",
-    "@types/yargs": "17.0.10",
-    "@typescript-eslint/eslint-plugin": "^5.0.0",
-    "@typescript-eslint/parser": "^5.50.0",
-    "@vitejs/plugin-react": "^3.1.0",
-    "autoprefixer": "^10.4.13",
-    "chai": "^4.3.4",
-    "eslint": "^8.20.0",
-    "eslint-plugin-jsdoc": "^39.3.3",
-    "eslint-plugin-prefer-arrow": "^1.2.3",
-    "eslint-plugin-react": "^7.32.2",
-    "eslint-plugin-react-hooks": "^4.6.0",
-    "js-yaml": "^4.1.0",
-    "mocha": "^10.0.0",
-    "postcss": "^8.4.21",
-    "prom-client": "^14.0.1",
-    "source-map-support": "^0.5.19",
-    "tailwindcss": "^3.2.4",
-    "ts-node": "^10.1.0",
-    "typescript": "^4.4.3",
-    "vite": "^4.1.1"
-  }
-}
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/pin.json b/pkgs/servers/matrix-synapse/matrix-appservice-slack/pin.json
deleted file mode 100644
index 3adfcbabae62..000000000000
--- a/pkgs/servers/matrix-synapse/matrix-appservice-slack/pin.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "2.1.2",
-  "srcHash": "sha256-e9k+5xvgHkVt/fKAr0XhYjbEzHYwdGRdqiPWWbT0T5M=",
-  "yarnHash": "0266rrfx0fnrhn64ivy4iygf6nl5vc5i08j6h72k2zrh3rg203kz"
-}
diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/update.sh b/pkgs/servers/matrix-synapse/matrix-appservice-slack/update.sh
deleted file mode 100755
index dc3bab3311f2..000000000000
--- a/pkgs/servers/matrix-synapse/matrix-appservice-slack/update.sh
+++ /dev/null
@@ -1,36 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=../../../../ -i bash -p nix curl jq prefetch-yarn-deps nix-prefetch-github nix-prefetch-git
-
-if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then
-  echo "Regenerates packaging data for matrix-appservice-slack."
-  echo "Usage: $0 [git release tag]"
-  exit 1
-fi
-
-version="$1"
-
-set -euo pipefail
-
-if [ -z "$version" ]; then
-  version="$(curl "https://api.github.com/repos/matrix-org/matrix-appservice-slack/releases?per_page=1" | jq -r '.[0].tag_name')"
-fi
-
-src="https://raw.githubusercontent.com/matrix-org/matrix-appservice-slack/$version"
-src_hash=$(nix-prefetch-github matrix-org matrix-appservice-slack --rev ${version} | jq -r .hash)
-
-tmpdir=$(mktemp -d)
-trap 'rm -rf "$tmpdir"' EXIT
-
-pushd $tmpdir
-curl -O "$src/yarn.lock"
-yarn_hash=$(prefetch-yarn-deps yarn.lock)
-popd
-
-curl -O "$src/package.json"
-cat > pin.json << EOF
-{
-  "version": "$version",
-  "srcHash": "$src_hash",
-  "yarnHash": "$yarn_hash"
-}
-EOF
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 994bc4f070b6..9efa9a79d234 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4175,10 +4175,6 @@ with pkgs;
   matrix-synapse-unwrapped = callPackage ../servers/matrix-synapse/default.nix { };
   matrix-synapse-plugins = recurseIntoAttrs matrix-synapse-unwrapped.plugins;
 
-  matrix-appservice-slack = callPackage ../servers/matrix-synapse/matrix-appservice-slack {
-    matrix-sdk-crypto-nodejs = matrix-sdk-crypto-nodejs-0_1_0-beta_3;
-    nodejs = nodejs_18;
-
   matrix-appservice-discord = callPackage ../servers/matrix-appservice-discord { };
 
   maubot = with python3Packages; toPythonApplication maubot;
