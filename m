From: "arexon" <arexonreal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] regolith: init at 1.5.1
Date: Sun, 19 Jan 2025 05:37:40 +0000
Message-ID: <374961.patch.e48e51ee81b3@nixpkgs.nixlore.dev>
In-Reply-To: <374961@nixpkgs.nixlore.dev>
References: <374961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374961/commits/e48e51ee81b3d359a61b9835a75eaa84f6332596
X-GitHub-Login: arexon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regolith: use string literal in repo attribute

regolith: add update script

regolith: add comment explaining why tests are disabled

regolith: add versionCheckHook, --version arg checking, and enable install check
---
 pkgs/by-name/re/regolith/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/re/regolith/package.nix

diff --git a/pkgs/by-name/re/regolith/package.nix b/pkgs/by-name/re/regolith/package.nix
new file mode 100644
index 000000000000..c1ee41899751
--- /dev/null
+++ b/pkgs/by-name/re/regolith/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+buildGoModule rec {
+  pname = "regolith";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "Bedrock-OSS";
+    repo = "regolith";
+    tag = version;
+    hash = "sha256-gTEQ2hu581tD1I/3iLHzE/2nekAG49/M6V6QeqPhYsA=";
+  };
+
+  # Requires network access.
+  doCheck = false;
+
+  vendorHash = "sha256-+4J4Z7lhbAphi6WUEJN9pzNXf6ROUKqN4NdKI2sQSW0=";
+
+  ldflags = [
+    "-X main.buildSource=nix"
+    "-X main.version=${version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Add-on Compiler for the Bedrock Edition of Minecraft";
+    homepage = "https://github.com/Bedrock-OSS/regolith";
+    changelog = "https://github.com/Bedrock-OSS/regolith/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arexon ];
+    mainProgram = "regolith";
+  };
+}
