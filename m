From: "Thao Le-Phuong" <tlephuon@ciena.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ember-language-server: init at 2.30.5
Date: Sat, 15 Feb 2025 02:56:51 +0000
Message-ID: <382209.patch.4ef70a51cc90@nixpkgs.nixlore.dev>
In-Reply-To: <382209@nixpkgs.nixlore.dev>
References: <382209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382209/commits/4ef70a51cc90b2f2dda2f3d59f674518a48179f6
X-GitHub-Login: Thao-Tran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../em/ember-language-server/package.nix      | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/em/ember-language-server/package.nix

diff --git a/pkgs/by-name/em/ember-language-server/package.nix b/pkgs/by-name/em/ember-language-server/package.nix
new file mode 100644
index 000000000000..6d2f68815d20
--- /dev/null
+++ b/pkgs/by-name/em/ember-language-server/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  nodejs,
+  yarnConfigHook,
+  yarnInstallHook,
+  yarnBuildHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ember-language-server";
+  version = "2.30.5";
+
+  src = fetchFromGitHub {
+    owner = "ember-tooling";
+    repo = "ember-language-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/6j71pBmZor7C1u9BkptwwQonh6ZWoLmMDCMOGCpMik=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-vWCG+FDf6XTNrgqOQGMnE6xNZ5A8PU5DA+FcTLLurIg=";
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
+  yarnBuildScript = "compile";
+
+  postInstall = ''
+    ln -s $out/bin/@ember-tooling/ember-language-server $out/bin/ember-language-server
+  '';
+
+  meta = {
+    description = "Language Server Protocol implementation for Ember.js projects";
+    homepage = "https://github.com/ember-tooling/ember-language-server";
+    changelog = "https://github.com/ember-tooling/ember-language-server/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ThaoTranLePhuong ];
+    mainProgram = "ember-language-server";
+  };
+})
