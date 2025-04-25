From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lasuite-docs-collaboration-server: init at 3.3.0
Date: Fri, 25 Apr 2025 16:20:23 +0000
Message-ID: <401798.patch.5d737e24b07f@nixpkgs.nixlore.dev>
In-Reply-To: <401798@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798/commits/5d737e24b07f81ce92190649d2f68f8a70d47ed7
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../environment_variables.patch               |  43 ++++++++
 .../package.nix                               | 100 ++++++++++++++++++
 2 files changed, 143 insertions(+)
 create mode 100644 pkgs/by-name/la/lasuite-docs-collaboration-server/environment_variables.patch
 create mode 100644 pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix

diff --git a/pkgs/by-name/la/lasuite-docs-collaboration-server/environment_variables.patch b/pkgs/by-name/la/lasuite-docs-collaboration-server/environment_variables.patch
new file mode 100644
index 000000000000..e84fcb2ccc34
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-docs-collaboration-server/environment_variables.patch
@@ -0,0 +1,43 @@
+From ab1de49ad9c23e73cddc4dd82a9fede4f56d28d0 Mon Sep 17 00:00:00 2001
+From: soyouzpanda <soyouzpanda@soyouzpanda.fr>
+Date: Tue, 29 Apr 2025 17:09:51 +0200
+Subject: [PATCH 2/2] =?UTF-8?q?=E2=9C=A8(frontend)=20support=20`=5FFILE`?=
+ =?UTF-8?q?=20envuronment=20variables=20for=20secrets?=
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Allow configuration variables that handles secrets to be read from a
+file given in an environment variable.
+---
+ src/frontend/servers/y-provider/src/env.ts | 13 +++++++++----
+ 1 files changed, 9 insertions(+), 4 deletions(-)
+
+diff --git a/servers/y-provider/src/env.ts b/servers/y-provider/src/env.ts
+index fe281930..e0e02cf5 100644
+--- a/servers/y-provider/src/env.ts
++++ b/servers/y-provider/src/env.ts
+@@ -1,11 +1,16 @@
++import { readFileSync } from 'fs';
++
+ export const COLLABORATION_LOGGING =
+   process.env.COLLABORATION_LOGGING || 'false';
+ export const COLLABORATION_SERVER_ORIGIN =
+   process.env.COLLABORATION_SERVER_ORIGIN || 'http://localhost:3000';
+-export const COLLABORATION_SERVER_SECRET =
+-  process.env.COLLABORATION_SERVER_SECRET || 'secret-api-key';
+-export const Y_PROVIDER_API_KEY =
+-  process.env.Y_PROVIDER_API_KEY || 'yprovider-api-key';
++export const COLLABORATION_SERVER_SECRET = process.env
++  .COLLABORATION_SERVER_SECRET_FILE
++  ? readFileSync(process.env.COLLABORATION_SERVER_SECRET_FILE, 'utf-8')
++  : process.env.COLLABORATION_SERVER_SECRET || 'secret-api-key';
++export const Y_PROVIDER_API_KEY = process.env.Y_PROVIDER_API_KEY_FILE
++  ? readFileSync(process.env.Y_PROVIDER_API_KEY_FILE, 'utf-8')
++  : process.env.Y_PROVIDER_API_KEY || 'yprovider-api-key';
+ export const PORT = Number(process.env.PORT || 4444);
+ export const SENTRY_DSN = process.env.SENTRY_DSN || '';
+ export const COLLABORATION_BACKEND_BASE_URL =
+-- 
+2.47.2
+
diff --git a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
new file mode 100644
index 000000000000..1173bc7e8247
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  fetchYarnDeps,
+  nodejs,
+  fixup-yarn-lock,
+  yarn,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lasuite-docs-collaboration-server";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "suitenumerique";
+    repo = "docs";
+    tag = "v${version}";
+    hash = "sha256-SLTNkK578YhsDtVBS4vH0E/rXx+rXZIyXMhqwr95QEA=";
+  };
+
+  sourceRoot = "source/src/frontend";
+
+  patches = [
+    # Support for $ENVIRONMENT_VARIABLE_FILE to be able to pass secret file
+    # See: https://github.com/suitenumerique/docs/pull/912
+    ./environment_variables.patch
+  ];
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/src/frontend/yarn.lock";
+    hash = "sha256-ei4xj+W2j5O675cpMAG4yCB3cPLeYwMhqKTacPWFjoo=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    fixup-yarn-lock
+    yarn
+    makeWrapper
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HOME=$(mktemp -d)
+    yarn config --offline set yarn-offline-mirror "$offlineCache"
+    fixup-yarn-lock yarn.lock
+
+    # Fixup what fixup-yarn-lock does not fix. Result in error if not fixed.
+    substituteInPlace yarn.lock \
+      --replace-fail '"@fastify/otel@https://codeload.github.com/getsentry/fastify-otel/tar.gz/ae3088d65e286bdc94ac5d722573537d6a6671bb"' '"@fastify/otel@^0.8.0"'
+
+    yarn install \
+        --frozen-lockfile \
+        --force \
+        --production=false \
+        --ignore-engines \
+        --ignore-platform \
+        --ignore-scripts \
+        --no-progress \
+        --non-interactive \
+        --offline
+
+    patchShebangs node_modules
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline COLLABORATION_SERVER run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{lib,bin}
+    cp -r {apps,node_modules,packages,servers} $out/lib
+
+    makeWrapper ${lib.getExe nodejs} "$out/bin/docs-collaboration-server" \
+      --add-flags "$out/lib/servers/y-provider/dist/start-server.js" \
+      --set NODE_PATH "$out/lib/node_modules"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A collaborative note taking, wiki and documentation platform that scales. Built with Django and React. Opensource alternative to Notion or Outline";
+    homepage = "https://github.com/suitenumerique/docs";
+    changelog = "https://github.com/suitenumerique/docs/blob/${src.tag}/CHANGELOG.md";
+    mainProgram = "docs-collaboration-server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    platforms = lib.platforms.all;
+  };
+}
