From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] olivetin: init at 2025.4.22
Date: Tue, 01 Apr 2025 00:55:16 +0000
Message-ID: <395047.patch.a875204b86d8@nixpkgs.nixlore.dev>
In-Reply-To: <395047@nixpkgs.nixlore.dev>
References: <395047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395047/commits/a875204b86d8d5865f6ac0c9fd87392375e8d272
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olivetin/package.nix | 138 +++++++++++++++++++++++++++
 pkgs/by-name/ol/olivetin/update.sh   |   9 ++
 2 files changed, 147 insertions(+)
 create mode 100644 pkgs/by-name/ol/olivetin/package.nix
 create mode 100755 pkgs/by-name/ol/olivetin/update.sh

diff --git a/pkgs/by-name/ol/olivetin/package.nix b/pkgs/by-name/ol/olivetin/package.nix
new file mode 100644
index 000000000000..00920ba1790a
--- /dev/null
+++ b/pkgs/by-name/ol/olivetin/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  stdenvNoCC,
+  writableTmpDirAsHomeHook,
+  buf,
+  protoc-gen-go,
+  protoc-gen-go-grpc,
+  grpc-gateway,
+  buildNpmPackage,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (
+  finalAttrs:
+
+  let
+    gen = stdenvNoCC.mkDerivation {
+      pname = "olivetin-gen";
+      inherit (finalAttrs) version src;
+
+      nativeBuildInputs = [
+        writableTmpDirAsHomeHook
+        buf
+        protoc-gen-go
+        protoc-gen-go-grpc
+        grpc-gateway
+      ];
+
+      buildPhase = ''
+        runHook preBuild
+
+        pushd proto
+        buf generate
+        popd
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        cp -r service/gen $out
+
+        runHook postInstall
+      '';
+
+      outputHashMode = "recursive";
+      outputHash = "sha256-KygZ7NqkfhczYy1YMR824Om4NTq06+KHa/jvmsCty3s=";
+    };
+
+    webui = buildNpmPackage {
+      pname = "olivetin-webui";
+      inherit (finalAttrs) version src;
+
+      npmDepsHash = "sha256-VxIPjpsbxEPP15cu5Wvz0qeDGXTMb2tojdry8YaHMVI=";
+
+      sourceRoot = "${finalAttrs.src.name}/webui.dev";
+
+      buildPhase = ''
+        runHook preBuild
+
+        npx parcel build --public-url "."
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        cp -r dist $out
+        cp -r *.png $out
+
+        runHook postInstall
+      '';
+    };
+  in
+
+  {
+    pname = "olivetin";
+    version = "2025.4.22";
+
+    src = fetchFromGitHub {
+      owner = "OliveTin";
+      repo = "OliveTin";
+      tag = finalAttrs.version;
+      hash = "sha256-dgoYGtBsyaCTgxCT/y7rU5B9pEvIU/yiLU2/pPm/vJU=";
+    };
+
+    modRoot = "service";
+
+    vendorHash = "sha256-yUW4BrC7Oqs+mvvZGp6oxdGQ9fxP5gQNacq6Pz5ZHAQ=";
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X main.version=${finalAttrs.version}"
+    ];
+
+    __darwinAllowLocalNetworking = true;
+
+    nativeBuildInputs = [ installShellFiles ];
+
+    preBuild = ''
+      ln -s ${gen} gen
+      substituteInPlace internal/config/config.go \
+        --replace-fail 'config.WebUIDir = "./webui"' 'config.WebUIDir = "${webui}"'
+      substituteInPlace internal/httpservers/webuiServer_test.go \
+        --replace-fail '"../webui/"' '"${webui}"'
+    '';
+
+    postInstall = ''
+      installManPage ../var/manpage/OliveTin.1.gz
+    '';
+
+    nativeInstallCheckInputs = [ versionCheckHook ];
+    versionCheckProgram = "${placeholder "out"}/bin/OliveTin";
+    versionCheckProgramArg = "-version";
+    doInstallCheck = true;
+
+    passthru = {
+      inherit gen webui;
+      updateScript = ./update.sh;
+    };
+
+    meta = {
+      description = "Gives safe and simple access to predefined shell commands from a web interface";
+      homepage = "https://www.olivetin.app/";
+      downloadPage = "https://github.com/OliveTin/OliveTin";
+      changelog = "https://github.com/OliveTin/OliveTin/releases/tag/${finalAttrs.version}";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ defelo ];
+      mainProgram = "OliveTin";
+    };
+  }
+)
diff --git a/pkgs/by-name/ol/olivetin/update.sh b/pkgs/by-name/ol/olivetin/update.sh
new file mode 100755
index 000000000000..88436b64bb58
--- /dev/null
+++ b/pkgs/by-name/ol/olivetin/update.sh
@@ -0,0 +1,9 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update common-updater-scripts
+
+set -euo pipefail
+
+nix-update olivetin --src-only
+update-source-version olivetin --source-key=gen --ignore-same-version
+update-source-version olivetin --source-key=webui.npmDeps --ignore-same-version
+update-source-version olivetin --source-key=goModules --ignore-same-version
