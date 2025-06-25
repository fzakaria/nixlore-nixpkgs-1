From: "Omar Jatoi" <git@omarjatoi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli: init at 0.1.1
Date: Wed, 25 Jun 2025 16:03:12 +0000
Message-ID: <419947.patch.a96605623fdd@nixpkgs.nixlore.dev>
In-Reply-To: <419947@nixpkgs.nixlore.dev>
References: <419947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419947/commits/a96605623fddab05d0f4b7f9a18d655d72b0373e
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli/package-lock.json | 26 +++++++++++++
 pkgs/by-name/ge/gemini-cli/package.nix       | 39 ++++++++++++++++++++
 pkgs/by-name/ge/gemini-cli/update.sh         | 15 ++++++++
 3 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ge/gemini-cli/package-lock.json
 create mode 100644 pkgs/by-name/ge/gemini-cli/package.nix
 create mode 100755 pkgs/by-name/ge/gemini-cli/update.sh

diff --git a/pkgs/by-name/ge/gemini-cli/package-lock.json b/pkgs/by-name/ge/gemini-cli/package-lock.json
new file mode 100644
index 000000000000..ce5477014bed
--- /dev/null
+++ b/pkgs/by-name/ge/gemini-cli/package-lock.json
@@ -0,0 +1,26 @@
+{
+  "name": "gemini-cli",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "dependencies": {
+        "@google/gemini-cli": "^0.1.1"
+      }
+    },
+    "node_modules/@google/gemini-cli": {
+      "version": "0.1.1",
+      "resolved": "https://registry.npmjs.org/@google/gemini-cli/-/gemini-cli-0.1.1.tgz",
+      "integrity": "sha512-6/NGntIvC2yBUPVYeMUP0MtmNgi+uBJPi+h/RmxPKRNBD1L8h+Y7VUJPpAoTi9Yl43fM6l2poPHtxwgPK1L6qA==",
+      "workspaces": [
+        "packages/*"
+      ],
+      "dependencies": {
+        "@google/gemini-cli": "^0.1.1"
+      },
+      "bin": {
+        "gemini": "bundle/gemini.js"
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
new file mode 100644
index 000000000000..9b8126d47d4e
--- /dev/null
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchzip,
+  nodejs_20,
+}:
+
+buildNpmPackage rec {
+  pname = "gemini-cli";
+  version = "0.1.1";
+
+  nodejs = nodejs_20;
+
+  src = fetchzip {
+    url = "https://registry.npmjs.org/@google/gemini-cli/-/gemini-cli-${version}.tgz";
+    hash = "sha256-ZKBiWzofqUC5sJN8FMrN4af74DYtksjyBZ4XZLbUrM0=";
+  };
+
+  npmDepsHash = "sha256-VWAjPZhsax4/nzircUwMMp7u0JNBpo+G5BYr+BHv9k8=";
+
+  postPatch = ''
+    cp ${./package-lock.json} package-lock.json
+  '';
+
+  dontNpmBuild = true;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "An open-source AI agent that brings the power of Gemini directly into your terminal";
+    homepage = "https://github.com/google-gemini/gemini-cli";
+    downloadPage = "https://www.npmjs.com/package/@google/gemini-cli";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      omarjatoi
+    ];
+    mainProgram = "gemini";
+  };
+}
diff --git a/pkgs/by-name/ge/gemini-cli/update.sh b/pkgs/by-name/ge/gemini-cli/update.sh
new file mode 100755
index 000000000000..178d913a131b
--- /dev/null
+++ b/pkgs/by-name/ge/gemini-cli/update.sh
@@ -0,0 +1,15 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nodePackages.npm nix-update
+
+set -euo pipefail
+
+version=$(npm view @google/gemini-cli version)
+
+# Generate updated lock file
+cd "$(dirname "${BASH_SOURCE[0]}")"
+npm i --package-lock-only @google/gemini-cli@"$version"
+rm -f package.json
+
+# Update version and hashes
+cd -
+nix-update gemini-cli --version "$version"
