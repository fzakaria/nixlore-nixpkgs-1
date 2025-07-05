From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-html-languageserver: init at 1.101.2
Date: Sat, 05 Jul 2025 11:20:12 +0000
Message-ID: <422691.patch.87821a2ef75b@nixpkgs.nixlore.dev>
In-Reply-To: <422691@nixpkgs.nixlore.dev>
References: <422691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422691/commits/87821a2ef75b8867f3f38a882f26e59f26c87f2f
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-typescript-deps.patch                 | 44 +++++++++++++++
 .../vs/vscode-html-languageserver/package.nix | 53 +++++++++++++++++++
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/vs/vscode-html-languageserver/add-typescript-deps.patch
 create mode 100644 pkgs/by-name/vs/vscode-html-languageserver/package.nix

diff --git a/pkgs/by-name/vs/vscode-html-languageserver/add-typescript-deps.patch b/pkgs/by-name/vs/vscode-html-languageserver/add-typescript-deps.patch
new file mode 100644
index 000000000000..fcf5721c1d0d
--- /dev/null
+++ b/pkgs/by-name/vs/vscode-html-languageserver/add-typescript-deps.patch
@@ -0,0 +1,44 @@
+diff --git a/package-lock.json b/package-lock.json
+index 8de56453512..e2d5fc6f722 100644
+--- a/package-lock.json
++++ b/package-lock.json
+@@ -10,6 +10,7 @@
+       "license": "MIT",
+       "dependencies": {
+         "@vscode/l10n": "^0.0.18",
++        "typescript": "^5.8.3",
+         "vscode-css-languageservice": "^6.3.6",
+         "vscode-html-languageservice": "^5.5.0",
+         "vscode-languageserver": "^10.0.0-next.13",
+@@ -45,6 +46,19 @@
+       "resolved": "https://registry.npmjs.org/@vscode/l10n/-/l10n-0.0.18.tgz",
+       "integrity": "sha512-KYSIHVmslkaCDyw013pphY+d7x1qV8IZupYfeIfzNA+nsaWHbn5uPuQRvdRFsa9zFzGeudPuoGoZ1Op4jrJXIQ=="
+     },
++    "node_modules/typescript": {
++      "version": "5.8.3",
++      "resolved": "https://registry.npmjs.org/typescript/-/typescript-5.8.3.tgz",
++      "integrity": "sha512-p1diW6TqL9L07nNxvRMM7hMMw4c5XOo/1ibL4aAIGmSAt9slTE1Xgw5KWuof2uTOvCg9BY7ZRi+GaF+7sfgPeQ==",
++      "license": "Apache-2.0",
++      "bin": {
++        "tsc": "bin/tsc",
++        "tsserver": "bin/tsserver"
++      },
++      "engines": {
++        "node": ">=14.17"
++      }
++    },
+     "node_modules/undici-types": {
+       "version": "6.20.0",
+       "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-6.20.0.tgz",
+diff --git a/package.json b/package.json
+index 64b426fa41a..a372f64f249 100644
+--- a/package.json
++++ b/package.json
+@@ -10,6 +10,7 @@
+   "main": "./out/node/htmlServerMain",
+   "dependencies": {
+     "@vscode/l10n": "^0.0.18",
++    "typescript": "^5.8.3",
+     "vscode-css-languageservice": "^6.3.6",
+     "vscode-html-languageservice": "^5.5.0",
+     "vscode-languageserver": "^10.0.0-next.13",
diff --git a/pkgs/by-name/vs/vscode-html-languageserver/package.nix b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
new file mode 100644
index 000000000000..a3e6906216fd
--- /dev/null
+++ b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nodejs,
+  typescript,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "vscode-html-languageserver";
+  version = "1.101.2";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "vscode";
+    tag = finalAttrs.version;
+    hash = "sha256-wdI6VlJ4WoSNnwgkb6dkVYcq/P/yzflv5mE9PuYBVx4=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/extensions/html-language-features/server";
+
+  npmDepsHash = "sha256-ONORb/r/jowASsdMdDlh0B6b2mG6Gkt2nHTMRSFMZiM=";
+
+  patches = [ ./add-typescript-deps.patch ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    typescript
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    tsc -p .
+    runHook postBuild
+  '';
+
+  dontNpmBuild = true;
+
+  postInstall = ''
+    makeBinaryWrapper ${lib.getExe' nodejs "node"} $out/bin/vscode-html-languageserver \
+      --add-flags $out/lib/node_modules/vscode-html-languageserver/out/node/htmlServerMain.js
+    ln -s $out/bin/vscode-html-languageserver $out/bin/vscode-html-language-server
+  '';
+
+  meta = {
+    description = "HTML language server";
+    homepage = "https://github.com/microsoft/vscode/tree/${finalAttrs.src.tag}/extensions/html-language-features/server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryota2357 ];
+    mainProgram = "vscode-html-languageserver";
+  };
+})
