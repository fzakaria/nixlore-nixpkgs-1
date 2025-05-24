From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.washan.cargo-appraiser: init at 0.2.2
Date: Sat, 24 May 2025 20:30:47 +0000
Message-ID: <410618.patch.10fa757089d1@nixpkgs.nixlore.dev>
In-Reply-To: <410618@nixpkgs.nixlore.dev>
References: <410618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410618/commits/10fa757089d101873050c10eac2e3c1c2eaa9efc
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |   2 +
 .../washan.cargo-appraiser/default.nix        | 106 ++++++++++++++++++
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/washan.cargo-appraiser/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index aeabf8f13601..573ddab461d3 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5315,6 +5315,8 @@ let
 
       wgsl-analyzer.wgsl-analyzer = callPackage ./wgsl-analyzer.wgsl-analyzer { };
 
+      washan.cargo-appraiser = callPackage ./washan.cargo-appraiser { };
+
       wholroyd.jinja = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "jinja";
diff --git a/pkgs/applications/editors/vscode/extensions/washan.cargo-appraiser/default.nix b/pkgs/applications/editors/vscode/extensions/washan.cargo-appraiser/default.nix
new file mode 100644
index 000000000000..63bc9f64eca1
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/washan.cargo-appraiser/default.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  nodejs,
+  pnpm,
+  vsce,
+  unzip,
+  jq,
+  moreutils,
+  cargo-appraiser,
+  setDefaultServerPath ? true,
+}:
+
+let
+  name = "cargo-appraiser";
+  publisher = "washan";
+  owner = "washanhanzi";
+  version = "0.2.2";
+  releaseTag = "vscode/v${version}";
+  extId = "${publisher}.${name}";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vscode-extension-${publisher}-${name}";
+  inherit version;
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = name;
+    tag = releaseTag;
+    hash = "sha256-7EIEAXAScZrMV5NXh9T5Os2+mh/iKIvaonAsjogvDW8=";
+  };
+
+  extSubDir = "editor/code";
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.extSubDir}";
+    fetcherVersion = 2;
+    hash = "sha256-Jl8ezMkuio2p3ToZ9Ka4Tc+uYqCfuE57AruzrFBbnXA=";
+  };
+
+  pnpmRoot = finalAttrs.extSubDir;
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
+    vsce
+    unzip
+  ]
+  ++ lib.optional setDefaultServerPath [
+    jq
+    moreutils
+  ];
+
+  postPatch = lib.optionalString setDefaultServerPath ''
+    pushd ${finalAttrs.extSubDir}
+
+    jq '(.contributes.configuration[] | select(.title == "cargo-appraiser") | .properties."cargo-appraiser.serverPath".default) = $s' \
+      --arg s "${lib.getExe cargo-appraiser}" \
+      package.json | sponge package.json
+
+    popd
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd ${finalAttrs.extSubDir}
+
+    pnpm run build
+
+    mkdir -p dist
+    unzip ./*.vsix 'extension/*' -d ./dist
+
+    popd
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
+    mv ${finalAttrs.extSubDir}/dist/extension/* $out/$installPrefix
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
+    description = "VS Code extension that integrates cargo-appraiser, a LSP server for Cargo.toml files, into VS Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=${extId}";
+    homepage = "https://github.com/${owner}/${name}";
+    changelog = "https://github.com/${owner}/${name}/releases/tag/${releaseTag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ timon ];
+  };
+})
