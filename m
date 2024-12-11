From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codesnap: init at 0.8.2
Date: Wed, 11 Dec 2024 16:00:17 +0000
Message-ID: <364266.patch.362f987f977a@nixpkgs.nixlore.dev>
In-Reply-To: <364266@nixpkgs.nixlore.dev>
References: <364266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364266/commits/362f987f977ae628b5299f88f6d76a170ba18df6
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codesnap/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/co/codesnap/package.nix

diff --git a/pkgs/by-name/co/codesnap/package.nix b/pkgs/by-name/co/codesnap/package.nix
new file mode 100644
index 000000000000..fcdcdc48c6c9
--- /dev/null
+++ b/pkgs/by-name/co/codesnap/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "codesnap";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "mistricky";
+    repo = "CodeSnap";
+    tag = "v${version}";
+    hash = "sha256-/eWqJ7CyHwYCOSoQHZ6047hWbVsp30JMXfeUeNci8xM=";
+  };
+
+  cargoHash = "sha256-trthuKmI7V6HQHb+uu1RjZy4+qIP1anyqPdHwzEUuLs=";
+
+  cargoBuildFlags = [
+    "-p"
+    "codesnap-cli"
+  ];
+  cargoTestFlags = cargoBuildFlags;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for generating beautiful code snippets";
+    homepage = "https://github.com/mistricky/CodeSnap";
+    changelog = "https://github.com/mistricky/CodeSnap/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nartsiss ];
+    mainProgram = "codesnap";
+  };
+}
