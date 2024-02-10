From: "Benjamin Fischer" <benjamin.fischer@evolutics.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prettier-plugin-sql-cst: init at 0.11.3
Date: Sat, 10 Feb 2024 17:20:30 +0000
Message-ID: <287825.patch.f702450f426c@nixpkgs.nixlore.dev>
In-Reply-To: <287825@nixpkgs.nixlore.dev>
References: <287825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287825/commits/f702450f426caa718aa27876b69ae5d3ddaa370e
X-GitHub-Login: evolutics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prettier is a well-known code formatter. While it does not have built-in support
for SQL code, there is this plugin SQL-CST (`prettier-plugin-sql-cst`).

Release notes: https://github.com/nene/prettier-plugin-sql-cst/releases

As for the alternatives, there already exists a NixOS package `sql-formatter` as
well as a Node.js package `prettier-plugin-sql`, both of which wrap the same SQL
formatter. However, as the author of this SQL formatter explains, they have
started `prettier-plugin-sql-cst` to improve the original tool (for details, see
https://github.com/sql-formatter-org/sql-formatter?tab=readme-ov-file#the-future).

`pkgs/by-name/po/postlight-parser` has served me as an example for a Yarn
package in Nix.
---
 .../pr/prettier-plugin-sql-cst/package.json   | 47 +++++++++++++++++++
 .../pr/prettier-plugin-sql-cst/package.nix    | 35 ++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier-plugin-sql-cst/package.json
 create mode 100644 pkgs/by-name/pr/prettier-plugin-sql-cst/package.nix

diff --git a/pkgs/by-name/pr/prettier-plugin-sql-cst/package.json b/pkgs/by-name/pr/prettier-plugin-sql-cst/package.json
new file mode 100644
index 000000000000..e011cf5fc6cd
--- /dev/null
+++ b/pkgs/by-name/pr/prettier-plugin-sql-cst/package.json
@@ -0,0 +1,47 @@
+{
+  "name": "prettier-plugin-sql-cst",
+  "version": "0.11.4",
+  "description": "Prettier plugin for SQL",
+  "author": "Rene Saarsoo <nene@triin.net>",
+  "license": "GPL-3.0-or-later",
+  "main": "dist/index.js",
+  "types": "dist/index.d.ts",
+  "repository": {
+    "type": "git",
+    "url": "https://github.com/nene/prettier-plugin-sql-cst"
+  },
+  "homepage": "https://github.com/nene/prettier-plugin-sql-cst",
+  "bugs": {
+    "url": "https://github.com/nene/prettier-plugin-sql-cst/issues"
+  },
+  "files": [
+    "dist/"
+  ],
+  "scripts": {
+    "prepublishOnly": "yarn analyze-field-access && yarn test && yarn build",
+    "clean": "rm -rf dist",
+    "build": "yarn clean && tsc",
+    "test": "yarn node --experimental-vm-modules $(yarn bin jest)",
+    "pretty": "prettier -w src/ test/",
+    "ts:check": "tsc --noEmit",
+    "analyze-field-access": "ts-node scripts/analyze-field-access.ts src/index.ts"
+  },
+  "keywords": [
+    "prettier",
+    "sql",
+    "plugin"
+  ],
+  "dependencies": {
+    "prettier": "^3.0.3",
+    "sql-parser-cst": "^0.27.1"
+  },
+  "devDependencies": {
+    "@types/jest": "^29.2.5",
+    "chalk": "^4.1.2",
+    "dedent-js": "^1.0.1",
+    "jest": "^29.7.0",
+    "ts-jest": "^29.1.1",
+    "ts-node": "^10.9.2",
+    "typescript": "^4.9.4"
+  }
+}
diff --git a/pkgs/by-name/pr/prettier-plugin-sql-cst/package.nix b/pkgs/by-name/pr/prettier-plugin-sql-cst/package.nix
new file mode 100644
index 000000000000..7989a7c725f8
--- /dev/null
+++ b/pkgs/by-name/pr/prettier-plugin-sql-cst/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, mkYarnPackage
+, fetchFromGitHub
+, fetchYarnDeps
+}:
+
+mkYarnPackage rec {
+  pname = "prettier-plugin-sql-cst";
+  version = "0.11.4";
+
+  src = fetchFromGitHub {
+    owner = "nene";
+    repo = "prettier-plugin-sql-cst";
+    rev = "v${version}";
+    hash = "sha256-k6m95FHeJ+iiWSeY++1zds/bo1RtNXbnv2spaY/M+L0="; # TODO: Fix.
+  };
+
+  packageJSON = ./package.json;
+
+  doDist = false;
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    hash = "sha256-Vs8bfkhEbPv33ew//HBeDnpQcyWveByHi1gUsdl2CNI="; # TODO: Fix.
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/nene/prettier-plugin-sql-cst/releases/tag/${src.rev}";
+    homepage = "https://github.com/nene/prettier-plugin-sql-cst";
+    description = "Prettier SQL plugin that uses sql-parser-cst";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ evolutics ];
+  };
+}
