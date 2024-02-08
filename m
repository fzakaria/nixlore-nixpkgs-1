From: "lelgenio" <lelgenio@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uglify-js: init at 3.17.4
Date: Thu, 08 Feb 2024 03:06:37 +0000
Message-ID: <287116.patch.6d0b3d119831@nixpkgs.nixlore.dev>
In-Reply-To: <287116@nixpkgs.nixlore.dev>
References: <287116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287116/commits/6d0b3d119831e0497a1ccf53d89c4de93e7e3f36
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/uglify-js/package-lock.json | 44 +++++++++++++++
 pkgs/by-name/ug/uglify-js/package.nix       | 62 +++++++++++++++++++++
 pkgs/by-name/ug/uglify-js/update.sh         | 32 +++++++++++
 3 files changed, 138 insertions(+)
 create mode 100644 pkgs/by-name/ug/uglify-js/package-lock.json
 create mode 100644 pkgs/by-name/ug/uglify-js/package.nix
 create mode 100755 pkgs/by-name/ug/uglify-js/update.sh

diff --git a/pkgs/by-name/ug/uglify-js/package-lock.json b/pkgs/by-name/ug/uglify-js/package-lock.json
new file mode 100644
index 000000000000..d06acd447164
--- /dev/null
+++ b/pkgs/by-name/ug/uglify-js/package-lock.json
@@ -0,0 +1,44 @@
+{
+  "name": "uglify-js",
+  "version": "3.17.4",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "name": "uglify-js",
+      "version": "3.17.4",
+      "license": "BSD-2-Clause",
+      "bin": {
+        "uglifyjs": "bin/uglifyjs"
+      },
+      "devDependencies": {
+        "acorn": "~8.7.1",
+        "semver": "~6.3.0"
+      },
+      "engines": {
+        "node": ">=0.8.0"
+      }
+    },
+    "node_modules/acorn": {
+      "version": "8.7.1",
+      "resolved": "https://registry.npmjs.org/acorn/-/acorn-8.7.1.tgz",
+      "integrity": "sha512-Xx54uLJQZ19lKygFXOWsscKUbsBZW0CPykPhVQdhIeIwrbPmJzqeASDInc8nKBnp/JT6igTs82qPXz069H8I/A==",
+      "dev": true,
+      "bin": {
+        "acorn": "bin/acorn"
+      },
+      "engines": {
+        "node": ">=0.4.0"
+      }
+    },
+    "node_modules/semver": {
+      "version": "6.3.1",
+      "resolved": "https://registry.npmjs.org/semver/-/semver-6.3.1.tgz",
+      "integrity": "sha512-BR7VvDCVHO+q2xBEWskxS6DJE1qRnb7DxzUrogb71CWoSficBxYsiAGd+Kl0mmq/MprG9yArRkyrQxTO6XjMzA==",
+      "dev": true,
+      "bin": {
+        "semver": "bin/semver.js"
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/ug/uglify-js/package.nix b/pkgs/by-name/ug/uglify-js/package.nix
new file mode 100644
index 000000000000..f1d660784791
--- /dev/null
+++ b/pkgs/by-name/ug/uglify-js/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+, testers
+, runCommand
+, writeText
+, uglify-js
+}:
+
+buildNpmPackage rec {
+  pname = "uglify-js";
+  version = "3.17.4";
+
+  src = fetchFromGitHub {
+    owner = "mishoo";
+    repo = "UglifyJS";
+    rev = "v${version}";
+    hash = "sha256-85ZpLSpKOWwNG9F2tQ6j2otOOCOAyuRUy9AYdpr9eFo=";
+  };
+
+  postPatch = ''
+    cp ${./package-lock.json} package-lock.json
+  '';
+
+  npmDepsHash = "sha256-8QNjjP/QlXs5oyr7MXouLAqGKuSjkV3KIe50mn6s3No=";
+
+  dontNpmBuild = true;
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests = {
+      version = testers.testVersion {
+        package = uglify-js;
+        command = "uglifyjs --version";
+      };
+
+      simple = testers.testEqualContents {
+        assertion = "uglify-js minifies a basic js file";
+        expected = writeText "expected" ''
+          console.log(1);
+        '';
+        actual = runCommand "actual"
+          {
+            nativeBuildInputs = [ uglify-js ];
+            base = writeText "base" ''
+              console . log  ( ( 1 ) ) ;
+            '';
+          } ''
+          uglifyjs $base > $out
+        '';
+      };
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/mishoo/UglifyJS";
+    description = "JavaScript parser / mangler / compressor / beautifier toolkit";
+    mainProgram = "uglifyjs";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ lelgenio ];
+  };
+}
diff --git a/pkgs/by-name/ug/uglify-js/update.sh b/pkgs/by-name/ug/uglify-js/update.sh
new file mode 100755
index 000000000000..635f7c04e0cc
--- /dev/null
+++ b/pkgs/by-name/ug/uglify-js/update.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p yq ripgrep common-updater-scripts nodejs prefetch-npm-deps
+
+set -xeu -o pipefail
+
+PACKAGE_DIR="$(realpath "$(dirname "$0")")"
+cd "$PACKAGE_DIR/.."
+while ! test -f default.nix; do cd .. ; done
+NIXPKGS_DIR="$PWD"
+
+version="$(
+  list-git-tags --url=https://github.com/mishoo/UglifyJS \
+  | rg '^v([\d.]+)$' -r '$1' \
+  | sort --version-sort \
+  | tail -n1
+)"
+update-source-version uglify-js "$version"
+
+TMPDIR="$(mktemp -d)"
+trap "rm -rf '$TMPDIR'" EXIT
+cd "$TMPDIR"
+
+src="$(nix-build --no-link "$NIXPKGS_DIR" -A uglify-js.src)"
+cp $src/package*.json .
+
+# Maybe one day upstream may ship a package-lock.json,
+# until then we must generate a fresh one
+test -f package-lock.json || npm install
+cp -v package-lock.json "$PACKAGE_DIR/package-lock.json"
+
+npmDepsHash=$(prefetch-npm-deps ./package-lock.json)
+sed -E "s@npmDepsHash = \".*?\"@npmDepsHash = \"$npmDepsHash\"@" -i "$PACKAGE_DIR/package.nix"
