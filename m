From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] grist-core: init node package
Date: Wed, 26 Jun 2024 12:28:50 +0000
Message-ID: <322633.patch.3a0af0bbf054@nixpkgs.nixlore.dev>
In-Reply-To: <322633@nixpkgs.nixlore.dev>
References: <322633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322633/commits/3a0af0bbf054b715f2cc7e88d31fbd1a14df662d
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grist-core/grist-run.sh.in | 14 +++++
 pkgs/by-name/gr/grist-core/package.nix     | 72 ++++++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/gr/grist-core/grist-run.sh.in
 create mode 100644 pkgs/by-name/gr/grist-core/package.nix

diff --git a/pkgs/by-name/gr/grist-core/grist-run.sh.in b/pkgs/by-name/gr/grist-core/grist-run.sh.in
new file mode 100644
index 000000000000..40e24dd24407
--- /dev/null
+++ b/pkgs/by-name/gr/grist-core/grist-run.sh.in
@@ -0,0 +1,14 @@
+#!/usr/bin/env bash
+
+set -eu
+
+export PATH=@path@
+# export GRIST_SANDBOX_FLAVOR=gvisor
+# export GVISOR_FLAGS="-unprivileged -ignore-cgroups"
+
+# export GRIST_INST_DIR=/tmp/grist
+# export GRIST_DATA_DIR=/tmp/grist/docs
+# export TYPEORM_DATABASE=/tmp/grist/db.sqlite3
+
+cd @gristOut@
+exec ./sandbox/run.sh
diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
new file mode 100644
index 000000000000..a8005e8f62b1
--- /dev/null
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -0,0 +1,72 @@
+{ lib, stdenv, fetchFromGitHub, fetchYarnDeps, mkYarnPackage, mkYarnModules
+, yarn, python3, sqlite, nodejs, gvisor, coreutils
+}: let
+
+  pname = "grist-core";
+  version = "1.1.15";
+
+  src = fetchFromGitHub {
+    owner = "gristlabs";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-pEcH0skMf/3/dckcPNG8VM/QMwrkKjkU8FllpJjXkQs=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = src + "/yarn.lock";
+    hash = "sha256-TxyQdI/tP7q6kevMQJbnXmaVhBiFOK+9C10feNupGxs=";
+  };
+
+in stdenv.mkDerivation {
+
+  inherit pname version src;
+  nativeBuildInputs = [
+    yarn nodejs python3
+    ## for @gristlabs/sqlite3
+    nodejs.pkgs.node-pre-gyp
+  ];
+  buildInputs = [
+    ## for @gristlabs/sqlite3
+    sqlite
+  ];
+
+  preUnpack = ''
+    export HOME=$NIX_BUILD_TOP/yarn_home
+  '';
+
+  patchPhase = ''
+    patchShebangs buildtools/*
+    # Do not look up in the registry, but in the offline cache.
+    # TODO: Ask upstream to fix this mess. see yarn2nix-moretea
+    sed -i -E '/resolved /{s|https://registry.yarnpkg.com/||;s|[@/:-]|_|g}' yarn.lock
+    rm .yarnrc
+  '';
+
+  configurePhase = ''
+    yarn config --offline set yarn-offline-mirror ${offlineCache}
+  '';
+
+  buildPhase = ''
+    yarn install --offline --frozen-lockfile --ignore-scripts
+    patchShebangs node_modules/*/bin/*
+    ( cd node_modules/@gristlabs/sqlite3
+      CPPFLAGS="-I${nodejs}/include/node" node-pre-gyp install \
+        --prefer-offline --build-from-source \
+        --nodedir=${nodejs}/include/node --sqlite=${sqlite.dev}
+      rm -r build-tmp-napi-v6 )
+    yarn --offline build:prod
+  '';
+  ## FIXME cannot prune despite 300M savings:
+  ## Error: Cannot find module 'chokidar'
+  # npm prune --omit=dev
+
+  installPhase = ''
+    mkdir -p $out/libexec $out/bin
+    cp -R . $out/libexec/grist
+    substitute ${./grist-run.sh.in} $out/bin/grist-run \
+      --subst-var-by gristOut $out/libexec/grist \
+      --subst-var-by path ${lib.makeBinPath [ nodejs coreutils gvisor ]}
+    chmod +x $out/bin/grist-run
+  '';
+
+}
