From: "cy" <hi@cything.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghost-cli: init at 1.26.1
Date: Thu, 19 Dec 2024 00:42:34 +0000
Message-ID: <366378.patch.bdffc59fe2eb@nixpkgs.nixlore.dev>
In-Reply-To: <366378@nixpkgs.nixlore.dev>
References: <366378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366378/commits/bdffc59fe2eb3f880713c9a6ccabdc0d42ecbf22
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghost-cli/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghost-cli/package.nix

diff --git a/pkgs/by-name/gh/ghost-cli/package.nix b/pkgs/by-name/gh/ghost-cli/package.nix
new file mode 100644
index 000000000000..43a9ee51388a
--- /dev/null
+++ b/pkgs/by-name/gh/ghost-cli/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnInstallHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ghost-cli";
+  version = "1.26.1";
+
+  src = fetchFromGitHub {
+    owner = "TryGhost";
+    repo = "Ghost-CLI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2zyRkPTQBzF+7nmlHPMi4S0BAdmUwIBkwD71y1y7Pn8=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-No+Hkb2ivrCSd0S9L5QxZ8ReX9NANMRITKHFvjzRSuc=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnInstallHook
+  ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = ''${placeholder "out"}/bin/ghost'';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "CLI Tool for installing & updating Ghost";
+    mainProgram = "ghost";
+    homepage = "https://ghost.org/docs/ghost-cli/";
+    changelog = "https://github.com/TryGhost/Ghost-CLI/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cything ];
+  };
+})
