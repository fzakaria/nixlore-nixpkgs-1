From: "onahp" <qbit.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yao-pkg: init at 6.1.1
Date: Fri, 06 Dec 2024 03:26:07 +0000
Message-ID: <362297.patch.7115a5f5eba8@nixpkgs.nixlore.dev>
In-Reply-To: <362297@nixpkgs.nixlore.dev>
References: <362297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362297/commits/7115a5f5eba8c63714c07981a46e0ee25694954d
X-GitHub-Login: sernl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix(yao-pkg): applying recommended changes
---
 pkgs/by-name/ya/yao-pkg/package.nix | 90 +++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/ya/yao-pkg/package.nix

diff --git a/pkgs/by-name/ya/yao-pkg/package.nix b/pkgs/by-name/ya/yao-pkg/package.nix
new file mode 100644
index 000000000000..3c06c3956719
--- /dev/null
+++ b/pkgs/by-name/ya/yao-pkg/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  fixup-yarn-lock,
+  makeWrapper,
+  nodejs,
+  yarn,
+  yarnBuildHook,
+  yarnConfigHook,
+  yarnInstallHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yao-pkg";
+  version = "6.1.1";
+
+  src = fetchFromGitHub {
+    owner = "yao-pkg";
+    repo = "pkg";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AQ+PVIWYgrflDsauxCfmvo40imlTAOW3vXhMtN+eKq4=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-7jIrhIuuHSkfQCnjifgYCEIHi169np78NLhuw6iZRyU=";
+  };
+
+  nativeBuildInputs = [
+    fixup-yarn-lock
+    makeWrapper
+    nodejs
+    yarn
+    yarnBuildHook
+    yarnConfigHook
+    yarnInstallHook
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HOME=$(mktemp -d)
+    yarn config --offline set yarn-offline-mirror ${finalAttrs.offlineCache}
+    fixup-yarn-lock yarn.lock
+    yarn --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive install
+    patchShebangs node_modules
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline prepare
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    yarn --offline --production install
+
+    mkdir -p "$out/lib/node_modules/pkg"
+    cp -r . "$out/lib/node_modules/pkg"
+
+    makeWrapper "${lib.getExe nodejs}" "$out/bin/pkg" \
+      --add-flags "$out/lib/node_modules/pkg/lib-es5/bin.js"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Package your Node.js project into an executable";
+    longDescription = ''
+      This command line interface enables you to package your Node.js project into
+      an executable that can be run even on devices without Node.js installed.
+      This is also the most active and updated fork of the original vercel/pkg project.
+      It packages your Node.js project into standalone executables, making it easy to
+      distribute without requiring Node.js to be installed on the target system.
+    '';
+    mainProgram = "pkg";
+    homepage = "https://github.com/yao-pkg/pkg";
+    license = lib.licenses.mit;
+    inherit (nodejs.meta) platforms;
+    maintainers = with lib.maintainers; [ onahp ];
+  };
+})
