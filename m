From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-css-languageserver: init at 1.101.2
Date: Sat, 28 Jun 2025 08:18:24 +0000
Message-ID: <420715.patch.f8b642b431d6@nixpkgs.nixlore.dev>
In-Reply-To: <420715@nixpkgs.nixlore.dev>
References: <420715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420715/commits/f8b642b431d66d4484c8e0cec18105ddc425d48b
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vs/vscode-css-languageserver/package.nix  | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/vs/vscode-css-languageserver/package.nix

diff --git a/pkgs/by-name/vs/vscode-css-languageserver/package.nix b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
new file mode 100644
index 000000000000..ac3f5e776ddf
--- /dev/null
+++ b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
@@ -0,0 +1,51 @@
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
+  pname = "vscode-css-languageserver";
+  version = "1.101.2";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "vscode";
+    tag = finalAttrs.version;
+    hash = "sha256-wdI6VlJ4WoSNnwgkb6dkVYcq/P/yzflv5mE9PuYBVx4=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/extensions/css-language-features/server";
+
+  npmDepsHash = "sha256-wGW2n+16NYHuFpYMq8nuvGgir8QwGc9Ud2yauR4ltIQ=";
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
+    makeBinaryWrapper ${nodejs}/bin/node $out/bin/vscode-css-languageserver \
+      --add-flags $out/lib/node_modules/vscode-css-languageserver/out/node/cssServerMain.js
+    ln -s $out/bin/vscode-css-languageserver $out/bin/vscode-css-language-server
+  '';
+
+  meta = {
+    description = "CSS language server";
+    homepage = "https://github.com/microsoft/vscode/tree/${finalAttrs.src.tag}/extensions/css-language-features/server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryota2357 ];
+    mainProgram = "vscode-css-languageserver";
+  };
+})
