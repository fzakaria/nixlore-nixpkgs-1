From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] homer: 24.11.4 -> 24.12.1
Date: Wed, 01 Jan 2025 17:13:06 +0000
Message-ID: <370004.patch.8bb29c85265f@nixpkgs.nixlore.dev>
In-Reply-To: <370004@nixpkgs.nixlore.dev>
References: <370004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370004/commits/8bb29c85265fd3851e93637a05d582a07cbd06c5
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 ...cifying-custom-sass-compiler-path-by.patch | 184 ++++++++++++++++++
 pkgs/by-name/ho/homer/package.nix             |   8 +-
 pkgs/by-name/ho/homer/sass-embedded.patch     | 133 -------------
 3 files changed, 188 insertions(+), 137 deletions(-)
 create mode 100644 pkgs/by-name/ho/homer/0001-build-enable-specifying-custom-sass-compiler-path-by.patch
 delete mode 100644 pkgs/by-name/ho/homer/sass-embedded.patch

diff --git a/pkgs/by-name/ho/homer/0001-build-enable-specifying-custom-sass-compiler-path-by.patch b/pkgs/by-name/ho/homer/0001-build-enable-specifying-custom-sass-compiler-path-by.patch
new file mode 100644
index 000000000000..6c98af6abf8e
--- /dev/null
+++ b/pkgs/by-name/ho/homer/0001-build-enable-specifying-custom-sass-compiler-path-by.patch
@@ -0,0 +1,184 @@
+From d4d4a299de39685e59f256c81d8e60ce6efd8b23 Mon Sep 17 00:00:00 2001
+From: Christoph Heiss <christoph@c8h4.io>
+Date: Wed, 1 Jan 2025 18:02:40 +0100
+Subject: [PATCH] build: enable specifying custom sass compiler path by env-var
+
+Signed-off-by: Felix Buehler <account@buehler.rocks>
+Signed-off-by: Christoph Heiss <christoph@c8h4.io>
+---
+ package.json                |  7 ++++++-
+ patches/sass-embedded.patch | 15 +++++++++++++++
+ pnpm-lock.yaml              | 35 ++++++++++++++++++++---------------
+ 3 files changed, 41 insertions(+), 16 deletions(-)
+ create mode 100644 patches/sass-embedded.patch
+
+diff --git a/package.json b/package.json
+index b66e6ff..94aaa86 100644
+--- a/package.json
++++ b/package.json
+@@ -28,5 +28,10 @@
+     "vite-plugin-pwa": "^0.21.0"
+   },
+   "license": "Apache-2.0",
+-  "packageManager": "pnpm@9.14.2+sha512.6e2baf77d06b9362294152c851c4f278ede37ab1eba3a55fda317a4a17b209f4dbb973fb250a77abc463a341fcb1f17f17cfa24091c4eb319cda0d9b84278387"
++  "packageManager": "pnpm@9.14.2+sha512.6e2baf77d06b9362294152c851c4f278ede37ab1eba3a55fda317a4a17b209f4dbb973fb250a77abc463a341fcb1f17f17cfa24091c4eb319cda0d9b84278387",
++  "pnpm": {
++    "patchedDependencies": {
++      "sass-embedded": "patches/sass-embedded.patch"
++    }
++  }
+ }
+diff --git a/patches/sass-embedded.patch b/patches/sass-embedded.patch
+new file mode 100644
+index 0000000..f941a8e
+--- /dev/null
++++ b/patches/sass-embedded.patch
+@@ -0,0 +1,15 @@
++diff --git a/dist/lib/src/compiler-path.js b/dist/lib/src/compiler-path.js
++index ae33aa3028e1a120d9e84b043bb19a71f1083b96..7a49d16a54982312ad638632d6750d7bec670f02 100644
++--- a/dist/lib/src/compiler-path.js
+++++ b/dist/lib/src/compiler-path.js
++@@ -24,6 +24,10 @@ function isLinuxMusl(path) {
++ }
++ /** The full command for the embedded compiler executable. */
++ exports.compilerCommand = (() => {
+++    const binPath = process.env.SASS_EMBEDDED_BIN_PATH;
+++    if (binPath) {
+++        return [binPath];
+++    }
++     const platform = process.platform === 'linux' && isLinuxMusl(process.execPath)
++         ? 'linux-musl'
++         : process.platform;
+diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
+index ecc1e3c..a7164d0 100644
+--- a/pnpm-lock.yaml
++++ b/pnpm-lock.yaml
+@@ -4,6 +4,11 @@ settings:
+   autoInstallPeers: true
+   excludeLinksFromLockfile: false
+ 
++patchedDependencies:
++  sass-embedded:
++    hash: 6wjvcsryx2tfkpottp4wf5nbzi
++    path: patches/sass-embedded.patch
++
+ importers:
+ 
+   .:
+@@ -26,7 +31,7 @@ importers:
+     devDependencies:
+       '@vitejs/plugin-vue':
+         specifier: ^5.2.0
+-        version: 5.2.0(vite@5.4.11(sass-embedded@1.81.0)(sass@1.79.5)(terser@5.35.0))(vue@3.5.13)
++        version: 5.2.0(vite@5.4.11(sass-embedded@1.81.0(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0))(vue@3.5.13)
+       '@vue/eslint-config-prettier':
+         specifier: ^10.0.0
+         version: 10.0.0(eslint@9.15.0)(prettier@3.3.3)
+@@ -44,13 +49,13 @@ importers:
+         version: 3.3.3
+       sass-embedded:
+         specifier: ^1.81.0
+-        version: 1.81.0
++        version: 1.81.0(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi)
+       vite:
+         specifier: ^5.4.11
+-        version: 5.4.11(sass-embedded@1.81.0)(sass@1.79.5)(terser@5.35.0)
++        version: 5.4.11(sass-embedded@1.81.0(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0)
+       vite-plugin-pwa:
+         specifier: ^0.21.0
+-        version: 0.21.0(vite@5.4.11(sass-embedded@1.81.0)(sass@1.79.5)(terser@5.35.0))(workbox-build@7.1.0)(workbox-window@7.1.0)
++        version: 0.21.0(vite@5.4.11(sass-embedded@1.81.0(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0))(workbox-build@7.1.0)(workbox-window@7.1.0)
+ 
+ packages:
+ 
+@@ -2548,7 +2553,7 @@ snapshots:
+   '@babel/code-frame@7.25.7':
+     dependencies:
+       '@babel/highlight': 7.25.7
+-      picocolors: 1.1.0
++      picocolors: 1.1.1
+ 
+   '@babel/compat-data@7.25.8': {}
+ 
+@@ -2715,7 +2720,7 @@ snapshots:
+       '@babel/helper-validator-identifier': 7.25.7
+       chalk: 2.4.2
+       js-tokens: 4.0.0
+-      picocolors: 1.1.0
++      picocolors: 1.1.1
+ 
+   '@babel/parser@7.25.8':
+     dependencies:
+@@ -3521,9 +3526,9 @@ snapshots:
+ 
+   '@types/trusted-types@2.0.7': {}
+ 
+-  '@vitejs/plugin-vue@5.2.0(vite@5.4.11(sass-embedded@1.81.0)(sass@1.79.5)(terser@5.35.0))(vue@3.5.13)':
++  '@vitejs/plugin-vue@5.2.0(vite@5.4.11(sass-embedded@1.81.0(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0))(vue@3.5.13)':
+     dependencies:
+-      vite: 5.4.11(sass-embedded@1.81.0)(sass@1.79.5)(terser@5.35.0)
++      vite: 5.4.11(sass-embedded@1.81.0(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0)
+       vue: 3.5.13
+ 
+   '@vue/compiler-core@3.5.13':
+@@ -4702,7 +4707,7 @@ snapshots:
+   sass-embedded-win32-x64@1.81.0:
+     optional: true
+ 
+-  sass-embedded@1.81.0:
++  sass-embedded@1.81.0(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi):
+     dependencies:
+       '@bufbuild/protobuf': 2.2.0
+       buffer-builder: 0.2.0
+@@ -4879,7 +4884,7 @@ snapshots:
+   terser@5.35.0:
+     dependencies:
+       '@jridgewell/source-map': 0.3.6
+-      acorn: 8.13.0
++      acorn: 8.14.0
+       commander: 2.20.3
+       source-map-support: 0.5.21
+ 
+@@ -4975,7 +4980,7 @@ snapshots:
+     dependencies:
+       browserslist: 4.24.0
+       escalade: 3.2.0
+-      picocolors: 1.1.0
++      picocolors: 1.1.1
+ 
+   uri-js@4.4.1:
+     dependencies:
+@@ -4987,18 +4992,18 @@ snapshots:
+ 
+   varint@6.0.0: {}
+ 
+-  vite-plugin-pwa@0.21.0(vite@5.4.11(sass-embedded@1.81.0)(sass@1.79.5)(terser@5.35.0))(workbox-build@7.1.0)(workbox-window@7.1.0):
++  vite-plugin-pwa@0.21.0(vite@5.4.11(sass-embedded@1.81.0(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0))(workbox-build@7.1.0)(workbox-window@7.1.0):
+     dependencies:
+       debug: 4.3.7
+       pretty-bytes: 6.1.1
+       tinyglobby: 0.2.10
+-      vite: 5.4.11(sass-embedded@1.81.0)(sass@1.79.5)(terser@5.35.0)
++      vite: 5.4.11(sass-embedded@1.81.0(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0)
+       workbox-build: 7.1.0
+       workbox-window: 7.1.0
+     transitivePeerDependencies:
+       - supports-color
+ 
+-  vite@5.4.11(sass-embedded@1.81.0)(sass@1.79.5)(terser@5.35.0):
++  vite@5.4.11(sass-embedded@1.81.0(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0):
+     dependencies:
+       esbuild: 0.21.5
+       postcss: 8.4.47
+@@ -5006,7 +5011,7 @@ snapshots:
+     optionalDependencies:
+       fsevents: 2.3.3
+       sass: 1.79.5
+-      sass-embedded: 1.81.0
++      sass-embedded: 1.81.0(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi)
+       terser: 5.35.0
+ 
+   vue-eslint-parser@9.4.3(eslint@9.15.0):
+-- 
+2.47.0
+
diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
index ea5143015c9f..38c31aa492b2 100644
--- a/pkgs/by-name/ho/homer/package.nix
+++ b/pkgs/by-name/ho/homer/package.nix
@@ -8,12 +8,12 @@
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "homer";
-  version = "24.11.4";
+  version = "24.12.1";
   src = fetchFromGitHub {
     owner = "bastienwirtz";
     repo = "homer";
     rev = "v${version}";
-    hash = "sha256-UaoBdYzTEYB1pkiTYrt4T7GjwMJWXPuW5VSl4MU8DCI=";
+    hash = "sha256-nOhovVqWlHPunwruJrgqFhhDxccKBp/iEyB3Y3C5Cz8=";
   };
 
   pnpmDeps = pnpm.fetchDeps {
@@ -23,11 +23,11 @@ stdenvNoCC.mkDerivation rec {
       src
       patches
       ;
-    hash = "sha256-5unoY8lPaX9sZAJEBICpxSddwLV8liK1tbamB2ulvew=";
+    hash = "sha256-+FijxCiI5pr6kp+/99DJJOJSI9w6pbtfW25SUyEcWio=";
   };
 
   # Enables specifying a custom Sass compiler binary path via `SASS_EMBEDDED_BIN_PATH` environment variable.
-  patches = [ ./sass-embedded.patch ];
+  patches = [ ./0001-build-enable-specifying-custom-sass-compiler-path-by.patch ];
 
   nativeBuildInputs = [
     nodejs
diff --git a/pkgs/by-name/ho/homer/sass-embedded.patch b/pkgs/by-name/ho/homer/sass-embedded.patch
deleted file mode 100644
index a7109354c7f4..000000000000
--- a/pkgs/by-name/ho/homer/sass-embedded.patch
+++ /dev/null
@@ -1,133 +0,0 @@
-diff --git a/package.json b/package.json
-index f121431..97f1b11 100644
---- a/package.json
-+++ b/package.json
-@@ -28,5 +28,10 @@
-     "vite-plugin-pwa": "^0.20.5"
-   },
-   "license": "Apache-2.0",
--  "packageManager": "pnpm@9.12.1+sha512.e5a7e52a4183a02d5931057f7a0dbff9d5e9ce3161e33fa68ae392125b79282a8a8a470a51dfc8a0ed86221442eb2fb57019b0990ed24fab519bf0e1bc5ccfc4"
-+  "packageManager": "pnpm@9.12.1+sha512.e5a7e52a4183a02d5931057f7a0dbff9d5e9ce3161e33fa68ae392125b79282a8a8a470a51dfc8a0ed86221442eb2fb57019b0990ed24fab519bf0e1bc5ccfc4",
-+  "pnpm": {
-+    "patchedDependencies": {
-+      "sass-embedded": "patches/sass-embedded.patch"
-+    }
-+  }
- }
-diff --git a/patches/sass-embedded.patch b/patches/sass-embedded.patch
-new file mode 100644
-index 0000000..f941a8e
---- /dev/null
-+++ b/patches/sass-embedded.patch
-@@ -0,0 +1,15 @@
-+diff --git a/dist/lib/src/compiler-path.js b/dist/lib/src/compiler-path.js
-+index ae33aa3028e1a120d9e84b043bb19a71f1083b96..7a49d16a54982312ad638632d6750d7bec670f02 100644
-+--- a/dist/lib/src/compiler-path.js
-++++ b/dist/lib/src/compiler-path.js
-+@@ -24,6 +24,10 @@ function isLinuxMusl(path) {
-+ }
-+ /** The full command for the embedded compiler executable. */
-+ exports.compilerCommand = (() => {
-++    const binPath = process.env.SASS_EMBEDDED_BIN_PATH;
-++    if (binPath) {
-++        return [binPath];
-++    }
-+     const platform = process.platform === 'linux' && isLinuxMusl(process.execPath)
-+         ? 'linux-musl'
-+         : process.platform;
-diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
-index 4c4267a..fd278e1 100644
---- a/pnpm-lock.yaml
-+++ b/pnpm-lock.yaml
-@@ -4,6 +4,11 @@ settings:
-   autoInstallPeers: true
-   excludeLinksFromLockfile: false
- 
-+patchedDependencies:
-+  sass-embedded:
-+    hash: 6wjvcsryx2tfkpottp4wf5nbzi
-+    path: patches/sass-embedded.patch
-+
- importers:
- 
-   .:
-@@ -26,7 +31,7 @@ importers:
-     devDependencies:
-       '@vitejs/plugin-vue':
-         specifier: ^5.1.4
--        version: 5.1.4(vite@5.4.9(sass-embedded@1.79.5)(sass@1.79.5)(terser@5.35.0))(vue@3.5.12)
-+        version: 5.1.4(vite@5.4.9(sass-embedded@1.79.5(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0))(vue@3.5.12)
-       '@vue/eslint-config-prettier':
-         specifier: ^10.0.0
-         version: 10.0.0(eslint@9.12.0)(prettier@3.3.3)
-@@ -44,13 +49,13 @@ importers:
-         version: 3.3.3
-       sass-embedded:
-         specifier: ^1.79.5
--        version: 1.79.5
-+        version: 1.79.5(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi)
-       vite:
-         specifier: ^5.4.9
--        version: 5.4.9(sass-embedded@1.79.5)(sass@1.79.5)(terser@5.35.0)
-+        version: 5.4.9(sass-embedded@1.79.5(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0)
-       vite-plugin-pwa:
-         specifier: ^0.20.5
--        version: 0.20.5(vite@5.4.9(sass-embedded@1.79.5)(sass@1.79.5)(terser@5.35.0))(workbox-build@7.1.0)(workbox-window@7.1.0)
-+        version: 0.20.5(vite@5.4.9(sass-embedded@1.79.5(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0))(workbox-build@7.1.0)(workbox-window@7.1.0)
- 
- packages:
- 
-@@ -3516,9 +3521,9 @@ snapshots:
- 
-   '@types/trusted-types@2.0.7': {}
- 
--  '@vitejs/plugin-vue@5.1.4(vite@5.4.9(sass-embedded@1.79.5)(sass@1.79.5)(terser@5.35.0))(vue@3.5.12)':
-+  '@vitejs/plugin-vue@5.1.4(vite@5.4.9(sass-embedded@1.79.5(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0))(vue@3.5.12)':
-     dependencies:
--      vite: 5.4.9(sass-embedded@1.79.5)(sass@1.79.5)(terser@5.35.0)
-+      vite: 5.4.9(sass-embedded@1.79.5(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0)
-       vue: 3.5.12
- 
-   '@vue/compiler-core@3.5.12':
-@@ -4693,7 +4698,7 @@ snapshots:
-   sass-embedded-win32-x64@1.79.5:
-     optional: true
- 
--  sass-embedded@1.79.5:
-+  sass-embedded@1.79.5(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi):
-     dependencies:
-       '@bufbuild/protobuf': 2.2.0
-       buffer-builder: 0.2.0
-@@ -4975,18 +4980,18 @@ snapshots:
- 
-   varint@6.0.0: {}
- 
--  vite-plugin-pwa@0.20.5(vite@5.4.9(sass-embedded@1.79.5)(sass@1.79.5)(terser@5.35.0))(workbox-build@7.1.0)(workbox-window@7.1.0):
-+  vite-plugin-pwa@0.20.5(vite@5.4.9(sass-embedded@1.79.5(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0))(workbox-build@7.1.0)(workbox-window@7.1.0):
-     dependencies:
-       debug: 4.3.7
-       pretty-bytes: 6.1.1
-       tinyglobby: 0.2.9
--      vite: 5.4.9(sass-embedded@1.79.5)(sass@1.79.5)(terser@5.35.0)
-+      vite: 5.4.9(sass-embedded@1.79.5(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0)
-       workbox-build: 7.1.0
-       workbox-window: 7.1.0
-     transitivePeerDependencies:
-       - supports-color
- 
--  vite@5.4.9(sass-embedded@1.79.5)(sass@1.79.5)(terser@5.35.0):
-+  vite@5.4.9(sass-embedded@1.79.5(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi))(sass@1.79.5)(terser@5.35.0):
-     dependencies:
-       esbuild: 0.21.5
-       postcss: 8.4.47
-@@ -4994,7 +4999,7 @@ snapshots:
-     optionalDependencies:
-       fsevents: 2.3.3
-       sass: 1.79.5
--      sass-embedded: 1.79.5
-+      sass-embedded: 1.79.5(patch_hash=6wjvcsryx2tfkpottp4wf5nbzi)
-       terser: 5.35.0
- 
-   vue-eslint-parser@9.4.3(eslint@9.12.0):
--- 
-2.47.0
