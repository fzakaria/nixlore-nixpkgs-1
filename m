From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nodePackages.uglify-js: repackage with buildNpmPackage"
Date: Wed, 03 Jul 2024 17:11:07 +0000
Message-ID: <324378.patch.677c5e2601a8@nixpkgs.nixlore.dev>
In-Reply-To: <324378@nixpkgs.nixlore.dev>
References: <324378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324378/commits/677c5e2601a861314d1c0016481bc2f4113ba451
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/uglify-js/package-lock.json   | 44 -------------
 pkgs/by-name/ug/uglify-js/package.nix         | 62 -------------------
 pkgs/by-name/ug/uglify-js/update.sh           | 37 -----------
 pkgs/development/node-packages/aliases.nix    |  1 -
 .../node-packages/main-programs.nix           |  1 +
 .../node-packages/node-packages.json          |  1 +
 6 files changed, 2 insertions(+), 144 deletions(-)
 delete mode 100644 pkgs/by-name/ug/uglify-js/package-lock.json
 delete mode 100644 pkgs/by-name/ug/uglify-js/package.nix
 delete mode 100755 pkgs/by-name/ug/uglify-js/update.sh

diff --git a/pkgs/by-name/ug/uglify-js/package-lock.json b/pkgs/by-name/ug/uglify-js/package-lock.json
deleted file mode 100644
index 961c9ef4314f..000000000000
--- a/pkgs/by-name/ug/uglify-js/package-lock.json
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  "name": "uglify-js",
-  "version": "3.18.0",
-  "lockfileVersion": 3,
-  "requires": true,
-  "packages": {
-    "": {
-      "name": "uglify-js",
-      "version": "3.18.0",
-      "license": "BSD-2-Clause",
-      "bin": {
-        "uglifyjs": "bin/uglifyjs"
-      },
-      "devDependencies": {
-        "acorn": "~8.7.1",
-        "semver": "~6.3.0"
-      },
-      "engines": {
-        "node": ">=0.8.0"
-      }
-    },
-    "node_modules/acorn": {
-      "version": "8.7.1",
-      "resolved": "https://registry.npmjs.org/acorn/-/acorn-8.7.1.tgz",
-      "integrity": "sha512-Xx54uLJQZ19lKygFXOWsscKUbsBZW0CPykPhVQdhIeIwrbPmJzqeASDInc8nKBnp/JT6igTs82qPXz069H8I/A==",
-      "dev": true,
-      "bin": {
-        "acorn": "bin/acorn"
-      },
-      "engines": {
-        "node": ">=0.4.0"
-      }
-    },
-    "node_modules/semver": {
-      "version": "6.3.1",
-      "resolved": "https://registry.npmjs.org/semver/-/semver-6.3.1.tgz",
-      "integrity": "sha512-BR7VvDCVHO+q2xBEWskxS6DJE1qRnb7DxzUrogb71CWoSficBxYsiAGd+Kl0mmq/MprG9yArRkyrQxTO6XjMzA==",
-      "dev": true,
-      "bin": {
-        "semver": "bin/semver.js"
-      }
-    }
-  }
-}
diff --git a/pkgs/by-name/ug/uglify-js/package.nix b/pkgs/by-name/ug/uglify-js/package.nix
deleted file mode 100644
index 4056c78af31f..000000000000
--- a/pkgs/by-name/ug/uglify-js/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-  testers,
-  runCommand,
-  writeText,
-  uglify-js,
-}:
-
-buildNpmPackage rec {
-  pname = "uglify-js";
-  version = "3.18.0";
-
-  src = fetchFromGitHub {
-    owner = "mishoo";
-    repo = "UglifyJS";
-    rev = "v${version}";
-    hash = "sha256-m+OEcvWEk4RX0C4re9TFZpkcBvSwl7qfIM+56t100ws=";
-  };
-
-  npmDepsHash = "sha256-iLWmNifHpVvFSFXkfItVpGlh6za9T9wSr1Af4CQQSGM=";
-
-  postPatch = ''
-    cp ${./package-lock.json} package-lock.json
-  '';
-
-  dontNpmBuild = true;
-
-  passthru = {
-    updateScript = ./update.sh;
-    tests = {
-      version = testers.testVersion { package = uglify-js; };
-
-      simple = testers.testEqualContents {
-        assertion = "uglify-js minifies a basic js file";
-        expected = writeText "expected" ''
-          console.log(1);
-        '';
-        actual =
-          runCommand "actual"
-            {
-              nativeBuildInputs = [ uglify-js ];
-              base = writeText "base" ''
-                console . log  ( ( 1 ) ) ;
-              '';
-            }
-            ''
-              uglifyjs $base > $out
-            '';
-      };
-    };
-  };
-
-  meta = {
-    homepage = "https://github.com/mishoo/UglifyJS";
-    description = "JavaScript parser / mangler / compressor / beautifier toolkit";
-    mainProgram = "uglifyjs";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ lelgenio ];
-  };
-}
diff --git a/pkgs/by-name/ug/uglify-js/update.sh b/pkgs/by-name/ug/uglify-js/update.sh
deleted file mode 100755
index a9ebcf39e93b..000000000000
--- a/pkgs/by-name/ug/uglify-js/update.sh
+++ /dev/null
@@ -1,37 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p ripgrep common-updater-scripts nodejs prefetch-npm-deps jq
-
-set -xeu -o pipefail
-
-PACKAGE_DIR="$(realpath "$(dirname "$0")")"
-cd "$PACKAGE_DIR/.."
-while ! test -f flake.nix; do cd .. ; done
-NIXPKGS_DIR="$PWD"
-
-version="$(
-  list-git-tags --url=https://github.com/mishoo/UglifyJS \
-  | rg '^v([\d.]+)$' -r '$1' \
-  | sort --version-sort \
-  | tail -n1
-)"
-update-source-version uglify-js "$version"
-
-TMPDIR="$(mktemp -d)"
-trap "rm -rf '$TMPDIR'" EXIT
-cd "$TMPDIR"
-
-src="$(nix-build --no-link "$NIXPKGS_DIR" -A uglify-js.src)"
-cp $src/package*.json .
-
-# Maybe one day upstream may ship a package-lock.json,
-# until then we must generate a fresh one
-test -f package-lock.json || npm install --package-lock-only
-cp -v package-lock.json "$PACKAGE_DIR/package-lock.json"
-
-prev_npm_hash=$(
-  nix-instantiate "$NIXPKGS_DIR" \
-  --eval --json -A uglify-js.npmDepsHash \
-  | jq -r .
-)
-new_npm_hash=$(prefetch-npm-deps ./package-lock.json)
-sd --fixed-strings "$prev_npm_hash" "$new_npm_hash" "$PACKAGE_DIR/package.nix"
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index e037716b3d67..1a31059d43c0 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -170,7 +170,6 @@ mapAliases {
   inherit (pkgs) titanium; # added 2023-08-17
   triton = pkgs.triton; # Added 2023-05-06
   typescript = pkgs.typescript; # Added 2023-06-21
-  inherit (pkgs) uglify-js; # added 2024-06-15
   inherit (pkgs) ungit; # added 2023-08-20
   inherit (pkgs) vim-language-server; # added 2024-06-25
   inherit (pkgs) vsc-leetcode-cli; # Added 2023-08-30
diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index aa638a37d398..871f61560564 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -52,6 +52,7 @@
   remod-cli = "remod";
   teck-programmer = "teck-firmware-upgrade";
   typescript-language-server = "typescript-language-server";
+  uglify-js = "uglifyjs";
   undollar = "$";
   vscode-json-languageserver = "vscode-json-languageserver";
   webtorrent-cli = "webtorrent";
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index d03ecc442155..9e004b5f8144 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -250,6 +250,7 @@
 , "ts-node"
 , "ttf2eot"
 , "typescript-language-server"
+, "uglify-js"
 , "undollar"
 , "unified-language-server"
 , "vega-cli"
