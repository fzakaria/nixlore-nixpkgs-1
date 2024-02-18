From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] gitbutler, gitbutler-ui: Pass EditorConfig test
Date: Sun, 18 Feb 2024 05:35:19 +0000
Message-ID: <289664.patch.2a07ea7927c2@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664/commits/2a07ea7927c2749007d1e7a35c19c88a09f8c780
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler-ui/package.json | 186 +++++++++++-----------
 pkgs/by-name/gi/gitbutler-ui/package.nix  |   2 +
 pkgs/by-name/gi/gitbutler/package.nix     |   2 +-
 3 files changed, 96 insertions(+), 94 deletions(-)

diff --git a/pkgs/by-name/gi/gitbutler-ui/package.json b/pkgs/by-name/gi/gitbutler-ui/package.json
index 63f7bafab23d..2fe82d93793f 100644
--- a/pkgs/by-name/gi/gitbutler-ui/package.json
+++ b/pkgs/by-name/gi/gitbutler-ui/package.json
@@ -1,95 +1,95 @@
 {
-	"name": "@gitbutler/ui",
-	"private": true,
-	"version": "0.0.0",
-	"type": "module",
-	"scripts": {
-		"dev": "vite dev",
-		"test": "vitest run --mode development",
-		"build:development": "vite build --mode development",
-		"build:nightly": "vite build --mode nightly",
-		"build": "vite build",
-		"check": "svelte-check --tsconfig ./tsconfig.json",
-		"check:watch": "pnpm check --watch",
-		"lint": "prettier --no-editorconfig --check . && eslint .",
-		"format": "prettier --no-editorconfig --write .",
-		"fix": "eslint --fix .",
-		"tauri": "tauri",
-		"prepare": "svelte-kit sync"
-	},
-	"devDependencies": {
-		"@codemirror/lang-cpp": "^6.0.2",
-		"@codemirror/lang-css": "^6.2.1",
-		"@codemirror/lang-html": "^6.4.8",
-		"@codemirror/lang-java": "^6.0.1",
-		"@codemirror/lang-javascript": "^6.2.1",
-		"@codemirror/lang-json": "^6.0.1",
-		"@codemirror/lang-markdown": "^6.2.4",
-		"@codemirror/lang-php": "^6.0.1",
-		"@codemirror/lang-python": "^6.1.4",
-		"@codemirror/lang-rust": "^6.0.1",
-		"@codemirror/lang-vue": "^0.1.3",
-		"@codemirror/lang-wast": "^6.0.2",
-		"@codemirror/lang-xml": "^6.0.2",
-		"@codemirror/language": "^6.10.1",
-		"@codemirror/legacy-modes": "^6.3.3",
-		"@codemirror/state": "^6.4.0",
-		"@codemirror/view": "^6.23.1",
-		"@lezer/common": "^1.2.1",
-		"@lezer/highlight": "^1.2.0",
-		"@octokit/rest": "^20.0.2",
-		"@replit/codemirror-lang-svelte": "^6.0.0",
-		"@sentry/sveltekit": "^7.100.1",
-		"@sveltejs/adapter-static": "^2.0.3",
-		"@sveltejs/kit": "^1.30.3",
-		"@tauri-apps/api": "^1.5.3",
-		"@types/crypto-js": "^4.2.2",
-		"@types/diff": "^5.0.9",
-		"@types/diff-match-patch": "^1.0.36",
-		"@types/lscache": "^1.3.4",
-		"@types/marked": "^5.0.2",
-		"@typescript-eslint/eslint-plugin": "^6.21.0",
-		"@typescript-eslint/parser": "^6.21.0",
-		"autoprefixer": "^10.4.17",
-		"class-transformer": "^0.5.1",
-		"crypto-js": "^4.2.0",
-		"date-fns": "^2.30.0",
-		"diff-match-patch": "^1.0.5",
-		"eslint": "^8.56.0",
-		"eslint-config-prettier": "^9.1.0",
-		"eslint-import-resolver-typescript": "^3.6.1",
-		"eslint-plugin-import": "^2.29.1",
-		"eslint-plugin-square-svelte-store": "^1.0.0",
-		"eslint-plugin-svelte": "^2.35.1",
-		"inter-ui": "^4.0.1",
-		"leven": "^4.0.0",
-		"lscache": "^1.3.2",
-		"marked": "^10.0.0",
-		"mm-jsr": "^3.0.2",
-		"nanoevents": "^9.0.0",
-		"nanoid": "^5.0.5",
-		"postcss": "^8.4.34",
-		"postcss-load-config": "^5.0.2",
-		"posthog-js": "1.105.1",
-		"prettier": "^3.2.5",
-		"prettier-plugin-svelte": "^3.1.2",
-		"prettier-plugin-tailwindcss": "^0.5.11",
-		"reflect-metadata": "^0.2.1",
-		"rxjs": "^7.8.1",
-		"svelte": "^4.2.10",
-		"svelte-check": "^3.6.3",
-		"svelte-floating-ui": "^1.5.8",
-		"svelte-french-toast": "^1.2.0",
-		"svelte-loadable-store": "^2.0.1",
-		"svelte-outclick": "^3.7.0",
-		"svelte-resize-observer": "^2.0.0",
-		"tailwindcss": "^3.4.1",
-		"tauri-plugin-context-menu": "^0.7.0",
-		"tauri-plugin-store-api": "github:tauri-apps/tauri-plugin-store#v1",
-		"tinykeys": "^2.1.0",
-		"tslib": "^2.6.2",
-		"typescript": "^5.3.3",
-		"vite": "^4.5.2",
-		"vitest": "^0.34.6"
-	}
+    "name": "@gitbutler/ui",
+    "private": true,
+    "version": "0.0.0",
+    "type": "module",
+    "scripts": {
+        "dev": "vite dev",
+        "test": "vitest run --mode development",
+        "build:development": "vite build --mode development",
+        "build:nightly": "vite build --mode nightly",
+        "build": "vite build",
+        "check": "svelte-check --tsconfig ./tsconfig.json",
+        "check:watch": "pnpm check --watch",
+        "lint": "prettier --no-editorconfig --check . && eslint .",
+        "format": "prettier --no-editorconfig --write .",
+        "fix": "eslint --fix .",
+        "tauri": "tauri",
+        "prepare": "svelte-kit sync"
+    },
+    "devDependencies": {
+        "@codemirror/lang-cpp": "^6.0.2",
+        "@codemirror/lang-css": "^6.2.1",
+        "@codemirror/lang-html": "^6.4.8",
+        "@codemirror/lang-java": "^6.0.1",
+        "@codemirror/lang-javascript": "^6.2.1",
+        "@codemirror/lang-json": "^6.0.1",
+        "@codemirror/lang-markdown": "^6.2.4",
+        "@codemirror/lang-php": "^6.0.1",
+        "@codemirror/lang-python": "^6.1.4",
+        "@codemirror/lang-rust": "^6.0.1",
+        "@codemirror/lang-vue": "^0.1.3",
+        "@codemirror/lang-wast": "^6.0.2",
+        "@codemirror/lang-xml": "^6.0.2",
+        "@codemirror/language": "^6.10.1",
+        "@codemirror/legacy-modes": "^6.3.3",
+        "@codemirror/state": "^6.4.0",
+        "@codemirror/view": "^6.23.1",
+        "@lezer/common": "^1.2.1",
+        "@lezer/highlight": "^1.2.0",
+        "@octokit/rest": "^20.0.2",
+        "@replit/codemirror-lang-svelte": "^6.0.0",
+        "@sentry/sveltekit": "^7.100.1",
+        "@sveltejs/adapter-static": "^2.0.3",
+        "@sveltejs/kit": "^1.30.3",
+        "@tauri-apps/api": "^1.5.3",
+        "@types/crypto-js": "^4.2.2",
+        "@types/diff": "^5.0.9",
+        "@types/diff-match-patch": "^1.0.36",
+        "@types/lscache": "^1.3.4",
+        "@types/marked": "^5.0.2",
+        "@typescript-eslint/eslint-plugin": "^6.21.0",
+        "@typescript-eslint/parser": "^6.21.0",
+        "autoprefixer": "^10.4.17",
+        "class-transformer": "^0.5.1",
+        "crypto-js": "^4.2.0",
+        "date-fns": "^2.30.0",
+        "diff-match-patch": "^1.0.5",
+        "eslint": "^8.56.0",
+        "eslint-config-prettier": "^9.1.0",
+        "eslint-import-resolver-typescript": "^3.6.1",
+        "eslint-plugin-import": "^2.29.1",
+        "eslint-plugin-square-svelte-store": "^1.0.0",
+        "eslint-plugin-svelte": "^2.35.1",
+        "inter-ui": "^4.0.1",
+        "leven": "^4.0.0",
+        "lscache": "^1.3.2",
+        "marked": "^10.0.0",
+        "mm-jsr": "^3.0.2",
+        "nanoevents": "^9.0.0",
+        "nanoid": "^5.0.5",
+        "postcss": "^8.4.34",
+        "postcss-load-config": "^5.0.2",
+        "posthog-js": "1.105.1",
+        "prettier": "^3.2.5",
+        "prettier-plugin-svelte": "^3.1.2",
+        "prettier-plugin-tailwindcss": "^0.5.11",
+        "reflect-metadata": "^0.2.1",
+        "rxjs": "^7.8.1",
+        "svelte": "^4.2.10",
+        "svelte-check": "^3.6.3",
+        "svelte-floating-ui": "^1.5.8",
+        "svelte-french-toast": "^1.2.0",
+        "svelte-loadable-store": "^2.0.1",
+        "svelte-outclick": "^3.7.0",
+        "svelte-resize-observer": "^2.0.0",
+        "tailwindcss": "^3.4.1",
+        "tauri-plugin-context-menu": "^0.7.0",
+        "tauri-plugin-store-api": "github:tauri-apps/tauri-plugin-store#v1",
+        "tinykeys": "^2.1.0",
+        "tslib": "^2.6.2",
+        "typescript": "^5.3.3",
+        "vite": "^4.5.2",
+        "vitest": "^0.34.6"
+    }
 }
diff --git a/pkgs/by-name/gi/gitbutler-ui/package.nix b/pkgs/by-name/gi/gitbutler-ui/package.nix
index 5e28a6b2ec7f..08d265cf1c27 100644
--- a/pkgs/by-name/gi/gitbutler-ui/package.nix
+++ b/pkgs/by-name/gi/gitbutler-ui/package.nix
@@ -17,6 +17,8 @@ mkYarnPackage rec {
 
   sourceRoot = "${src.name}/gitbutler-ui";
 
+  # The package.json must use spaces instead of upstream's tabs to pass Nixpkgs
+  # CI.
   # To generate the Yarn lockfile, run `yarn install`.
   # There is no way to import the tagged pnpm lockfile, so make sure to test the
   # result thoughly as dependency versions may differ from the release.
diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index a21d11e33065..49af0aa40347 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage rec {
   postPatch = ''
     # Use the correct path to the prebuilt UI assets.
     substituteInPlace gitbutler-app/tauri.conf.json \
-      --replace-fail '../gitbutler-ui/build' '${gitbutler-ui}' 
+      --replace-fail '../gitbutler-ui/build' '${gitbutler-ui}'
 
     # Since `cargo build` is used instead of `tauri build`, configs are merged manually.
     # Disable the updater, as it is not needed for Nixpkgs.
