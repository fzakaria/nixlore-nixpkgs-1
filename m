From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] webpack-cli: init at 5.1.4
Date: Wed, 04 Dec 2024 01:06:04 +0000
Message-ID: <361616.patch.78550eef9418@nixpkgs.nixlore.dev>
In-Reply-To: <361616@nixpkgs.nixlore.dev>
References: <361616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361616/commits/78550eef9418525a157648a7feeab354f5ccb66c
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webpack-cli/package.nix | 61 +++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/we/webpack-cli/package.nix

diff --git a/pkgs/by-name/we/webpack-cli/package.nix b/pkgs/by-name/we/webpack-cli/package.nix
new file mode 100644
index 000000000000..68b8a8ae80f9
--- /dev/null
+++ b/pkgs/by-name/we/webpack-cli/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  yarnInstallHook,
+  nodejs,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "webpack-cli";
+  version = "5.1.4";
+
+  src = fetchFromGitHub {
+    owner = "webpack";
+    repo = "webpack-cli";
+    rev = "refs/tags/webpack-cli@${finalAttrs.version}";
+    hash = "sha256-OjehyUw54n7/CKbDTVFCtcUp88tJCLUlBCJBQRXoyZM=";
+  };
+
+  yarnKeepDevDeps = true;
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-+SntrxvFoReQXqyFqnCRCx3nftzcNioQCw6IHe8GztI=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    # Needed for executing package.json scripts
+    nodejs
+  ];
+
+  preInstall = ''
+    cp -r node_modules/* packages/webpack-cli/node_modules/
+    cp yarn.lock packages/webpack-cli/yarn.lock
+    cd packages/webpack-cli
+  '';
+
+  postFixup = ''
+    mv $out/bin/webpack-cli $out/bin/webpack
+  '';
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "webpack-cli@";
+  };
+
+  meta = {
+    changelog = "https://github.com/webpack/webpack-cli/blob/webpack-cli%2540${finalAttrs.version}/CHANGELOG.md";
+    description = "Webpack's Command Line Interface";
+    homepage = "https://webpack.js.org/api/cli/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    mainProgram = "webpack";
+  };
+})
