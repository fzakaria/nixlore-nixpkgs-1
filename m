From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.jjk.jjk: init at 0.8.1
Date: Sun, 22 Jun 2025 15:55:44 +0000
Message-ID: <419028.patch.6b2da9943d08@nixpkgs.nixlore.dev>
In-Reply-To: <419028@nixpkgs.nixlore.dev>
References: <419028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419028/commits/6b2da9943d08fa932442429badfdff7cb4c8de3e
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |   2 +
 .../vscode/extensions/jjk.jjk/default.nix     | 109 ++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 2be6842a5a42..bdb474ec6435 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2771,6 +2771,8 @@ let
         };
       };
 
+      jjk.jjk = callPackage ./jjk.jjk { };
+
       jroesch.lean = buildVscodeMarketplaceExtension rec {
         mktplcRef = {
           name = "lean";
diff --git a/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix b/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix
new file mode 100644
index 000000000000..b73d9c5730fe
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  npmHooks,
+  fetchNpmDeps,
+  typescript,
+  nodejs,
+  vsce,
+  zig,
+  unzip,
+  moreutils,
+}:
+
+let
+  name = "jjk";
+  publisher = "jjk";
+  owner = "keanemind";
+  version = "0.8.1";
+  releaseTag = "v${version}";
+  extId = "${publisher}.${name}";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = name;
+    tag = releaseTag;
+    hash = "sha256-zB3CflSUNmNfTijl37AXsGww2LuFEONQQA43bfku3f8=";
+  };
+
+  fakeeditorPkg = stdenv.mkDerivation {
+    pname = "fakeeditor";
+    inherit version src;
+    nativeBuildInputs = [
+      zig.hook
+    ];
+    sourceRoot = "${src.name}/src/fakeeditor";
+    meta.mainProgram = "fakeeditor";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vscode-extension-${publisher}-${name}";
+  inherit version src;
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-er2Sy1NSnTSEbFH7w3Kcr3/+vkc8n1ju72n+LtjrR2Y=";
+  };
+
+  nativeBuildInputs = [
+    npmHooks.npmConfigHook
+    typescript
+    nodejs
+    vsce
+    unzip
+    moreutils
+  ];
+
+  postPatch = ''
+    sed 's/&& npm run build-fakeeditor[^"]*//g' package.json | sponge package.json
+    substituteInPlace src/repository.ts \
+      --replace-fail 'const fakeEditorExecutables' 'const _fakeEditorExecutables' \
+      --replace-fail 'fakeEditorExecutables[process.platform]?.[process.arch];' 'null; fakeEditorPath = "${lib.getExe fakeeditorPkg}";'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    node esbuild.js --production
+    cp -r src/webview dist/
+    cp src/config.toml dist/
+    mkdir -p dist/codicons
+    cp -r node_modules/@vscode/codicons/dist/* dist/codicons/
+
+    vsce package --allow-star-activation --out ./${name}-${version}.vsix
+
+    mkdir -p unpacked
+    unzip ./${name}-${version}.vsix 'extension/*' -d ./unpacked
+
+    echo ${fakeeditorPkg}
+
+    runHook postBuild
+  '';
+
+  installPrefix = "share/vscode/extensions/${extId}";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/$installPrefix
+    mv ./unpacked/extension/* $out/$installPrefix
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    vscodeExtPublisher = publisher;
+    vscodeExtName = name;
+    vscodeExtUniqueId = extId;
+  };
+
+  meta = {
+    description = "VS Code Extension for Jujutsu (jj) VCS support";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=${extId}";
+    homepage = "https://github.com/${owner}/${name}";
+    changelog = "https://github.com/${owner}/${name}/releases/tag/${releaseTag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ timon ];
+  };
+})
