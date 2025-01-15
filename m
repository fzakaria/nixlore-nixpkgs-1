From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-conventional-commits: init at 2.7.2
Date: Wed, 15 Jan 2025 03:49:40 +0000
Message-ID: <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
In-Reply-To: <373930@nixpkgs.nixlore.dev>
References: <373930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373930/commits/2206f31a0daf3d8df6cfc1cb1d8ad54c1599fb26
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/git-conventional-commits/package.nix   | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-conventional-commits/package.nix

diff --git a/pkgs/by-name/gi/git-conventional-commits/package.nix b/pkgs/by-name/gi/git-conventional-commits/package.nix
new file mode 100644
index 000000000000..954247d554f4
--- /dev/null
+++ b/pkgs/by-name/gi/git-conventional-commits/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  version = "2.7.2";
+in
+buildNpmPackage {
+  pname = "git-conventional-commits";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "qoomon";
+    repo = "git-conventional-commits";
+    tag = "v${version}";
+    hash = "sha256-3X5AnpIzqszKjMqFgUr9wzyzDpnRJ94hcBJpQ8J9H/c=";
+  };
+
+  npmDepsHash = "sha256-XUDWvoJTpOQZCUyYbijD/hA1HVseHO19vAheJrPd1Gk=";
+
+  dontNpmBuild = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/qoomon/git-conventional-commits";
+    description = "Generate semantic versions, markdown changelogs, and validate commit messages";
+    changelog = "https://github.com/qoomon/git-conventional-commits/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yzx9 ];
+    mainProgram = "git-conventional-commits";
+  };
+}
