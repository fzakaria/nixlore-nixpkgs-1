From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-hookshot: 6.0.3 -> 7.0.0
Date: Fri, 30 May 2025 14:04:28 +0000
Message-ID: <412359.patch.943cc6fc1d9e@nixpkgs.nixlore.dev>
In-Reply-To: <412359@nixpkgs.nixlore.dev>
References: <412359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412359/commits/943cc6fc1d9e93de09c1b18d4a5680c51884cac3
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matrix-org/matrix-hookshot/releases/tag/7.0.0
---
 pkgs/by-name/ma/matrix-hookshot/package.json | 22 +++++++++++---------
 pkgs/by-name/ma/matrix-hookshot/pin.json     |  8 +++----
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-hookshot/package.json b/pkgs/by-name/ma/matrix-hookshot/package.json
index 157be7de5f58..c954ca35e9bf 100644
--- a/pkgs/by-name/ma/matrix-hookshot/package.json
+++ b/pkgs/by-name/ma/matrix-hookshot/package.json
@@ -1,6 +1,6 @@
 {
   "name": "matrix-hookshot",
-  "version": "6.0.3",
+  "version": "7.0.0",
   "description": "A bridge between Matrix and multiple project management services, such as GitHub, GitLab and JIRA.",
   "main": "lib/app.js",
   "repository": "https://github.com/matrix-org/matrix-hookshot",
@@ -32,10 +32,11 @@
     "start:matrixsender": "node --require source-map-support/register lib/App/MatrixSenderApp.js",
     "start:resetcrypto": "node --require source-map-support/register lib/App/ResetCryptoStore.js",
     "test": "NODE_OPTIONS=--no-experimental-strip-types mocha -r ts-node/register tests/init.ts 'tests/*.ts'  'tests/**/*.ts'",
-    "test:e2e": "NODE_OPTIONS=--no-experimental-strip-types tsc --p tsconfig.spec.json && cp ./lib/libRs.js ./lib/matrix-hookshot-rs.node ./spec-lib/src  && yarn node --experimental-vm-modules $(yarn bin jest)",
+    "test:e2e": "vitest",
     "test:cover": "NODE_OPTIONS=--no-experimental-strip-types nyc --reporter=lcov --reporter=text yarn test",
     "lint": "yarn run lint:js && yarn run lint:rs",
-    "lint:js": "eslint",
+    "lint:js": "yarn prettier -c src tests spec web scripts docs && eslint",
+    "lint:js:apply": "yarn prettier -w src tests spec web scripts docs && eslint --fix",
     "lint:rs": "cargo fmt --all -- --check && cargo clippy -- -Dwarnings",
     "lint:rs:apply": "cargo clippy --fix && cargo fmt --all",
     "generate-default-config": "ts-node src/config/Defaults.ts --config > config.sample.yml",
@@ -51,7 +52,7 @@
     "@vector-im/compound-design-tokens": "^2.0.1",
     "@vector-im/compound-web": "^7.3.0",
     "ajv": "^8.11.0",
-    "axios": "^1.7.9",
+    "axios": "^1.8.2",
     "clsx": "^2.1.1",
     "cors": "^2.8.5",
     "date-fns": "^4.1.0",
@@ -76,12 +77,14 @@
     "source-map-support": "^0.5.21",
     "string-argv": "^0.3.1",
     "tiny-typed-emitter": "^2.1.0",
+    "url-join": "^5.0.0",
     "vite-plugin-magical-svg": "^1.1.1",
     "winston": "^3.11.0",
     "xml2js": "^0.6.2",
     "yaml": "^2.3.4"
   },
   "devDependencies": {
+    "@babel/core": "^7.26.9",
     "@codemirror/lang-javascript": "^6.0.2",
     "@eslint/eslintrc": "^3.2.0",
     "@eslint/js": "^9.15.0",
@@ -90,13 +93,13 @@
     "@octokit/webhooks-types": "^7.6.1",
     "@preact/preset-vite": "^2.9.1",
     "@rollup/plugin-alias": "^5.1.0",
+    "@testcontainers/redis": "^10.25.0",
     "@tsconfig/node22": "^22",
     "@types/ajv": "^1.0.0",
     "@types/busboy": "^1.5.4",
     "@types/chai": "^4.2.22",
     "@types/cors": "^2.8.12",
     "@types/express": "^4.17.14",
-    "@types/jest": "^29.5.11",
     "@types/jira-client": "^7.1.0",
     "@types/markdown-it": "^13.0.7",
     "@types/micromatch": "^4.0.1",
@@ -105,25 +108,24 @@
     "@types/node": "^22",
     "@types/xml2js": "^0.4.11",
     "@uiw/react-codemirror": "^4.12.3",
-    "@babel/core": "^7.26.9",
-    "babel-jest": "^29.7.0",
     "busboy": "^1.6.0",
     "chai": "^4",
     "eslint": "^9.15.0",
     "eslint-plugin-chai-expect": "^3.1.0",
     "eslint-plugin-mocha": "^10.5.0",
     "eslint-plugin-react": "^7.37.2",
-    "homerunner-client": "^1.1.0",
-    "jest": "^29.7.0",
     "mocha": "^10.8.2",
     "nyc": "^17.1.0",
     "preact": "^10.26.2",
+    "prettier": "^3.5.3",
     "rimraf": "6.0.1",
     "sass": "^1.81.0",
+    "testcontainers": "^10.25.0",
     "ts-node": "10.9.2",
     "typescript": "^5.7.2",
     "typescript-eslint": "^8.16.0",
-    "vite": "^5.4.12"
+    "vite": "^5.4.19",
+    "vitest": "^3.1.3"
   },
   "packageManager": "yarn@1.22.22+sha512.a6b2f7906b721bba3d67d4aff083df04dad64c399707841b7acf00f6b133b7ac24255f2652fa22ae3534329dc6180534e98d17432037ff6fd140556e2bb3137e"
 }
diff --git a/pkgs/by-name/ma/matrix-hookshot/pin.json b/pkgs/by-name/ma/matrix-hookshot/pin.json
index d7f4ae38ab69..bebd0a297af8 100644
--- a/pkgs/by-name/ma/matrix-hookshot/pin.json
+++ b/pkgs/by-name/ma/matrix-hookshot/pin.json
@@ -1,6 +1,6 @@
 {
-  "version": "6.0.3",
-  "srcHash": "sha256-r7CMHaLkb+YMHjBmItal1+Fa9GW7qwIcgUIY9DdfTgM=",
-  "yarnHash": "1mga0d81xsydqrr8wbwysm4d74xjw13dicw66x3zbqn94lpcsw6g",
-  "cargoHash": "sha256-4Ix5eqv3BMoTzfadayJqXICW+zZzSp2e6XJQrWraW60="
+  "version": "7.0.0",
+  "srcHash": "sha256-MBET/oRvCToCnkUsbSK/6BzE2nrg33BzVuKAuu2BnkQ=",
+  "yarnHash": "1lmakjgpflx8zcvl4ycn529dgkyp8yic9xhpwajdyj6dc56blpbb",
+  "cargoHash": "sha256-1eBiLZHGNJxXNCVavkKt0xckAD2cilOW2wNCtqJ8O4g="
 }
