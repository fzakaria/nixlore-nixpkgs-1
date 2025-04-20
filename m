From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-core-utils: init at 5.14.1
Date: Sun, 20 Apr 2025 18:17:20 +0000
Message-ID: <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
In-Reply-To: <400366@nixpkgs.nixlore.dev>
References: <400366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400366/commits/7b1ad552e1543f423137e819f74b03b1f2c9afe6
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/node-core-utils/package.nix | 42 +++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/no/node-core-utils/package.nix

diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
new file mode 100644
index 000000000000..4a4978de2084
--- /dev/null
+++ b/pkgs/by-name/no/node-core-utils/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchurl,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "node-core-utils";
+  version = "5.14.1";
+
+  src = fetchFromGitHub {
+    owner = "nodejs";
+    repo = "node-core-utils";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-F+WMwyMw4cgGevcgi7vUkboXjZmBpPKsTUDvM6NHr0o=";
+  };
+
+  npmDepsHash = "sha256-fMWb17t+ARJYsA7DgEBDY3vfbLrrCQiECRy947I90uI=";
+
+  dontNpmBuild = true;
+  dontNpmPrune = true;
+  npmInstallFlags = [ "--omit=dev" ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/git-node";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "CLI tools for Node.js Core collaborators";
+    homepage = "https://github.com/nodejs/node-core-utils";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aduh95 ];
+  };
+})
