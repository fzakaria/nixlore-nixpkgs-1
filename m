From: "Cameron Mora" <scoutmorag@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] github-distributed-owners: init at 0.1.11
Date: Sat, 21 Jun 2025 02:17:09 +0000
Message-ID: <418605.patch.fe178c802f63@nixpkgs.nixlore.dev>
In-Reply-To: <418605@nixpkgs.nixlore.dev>
References: <418605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418605/commits/fe178c802f630554a55e4f9b5b11f70473c04ba6
X-GitHub-Login: cameroncuttingedge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/gi/github-distributed-owners/package.nix

Co-authored-by: awwpotato <awwpotato@voidq.com>

Update pkgs/by-name/gi/github-distributed-owners/package.nix

Co-authored-by: awwpotato <awwpotato@voidq.com>
---
 .../gi/github-distributed-owners/package.nix  | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/gi/github-distributed-owners/package.nix

diff --git a/pkgs/by-name/gi/github-distributed-owners/package.nix b/pkgs/by-name/gi/github-distributed-owners/package.nix
new file mode 100644
index 000000000000..4d8c8500e6d1
--- /dev/null
+++ b/pkgs/by-name/gi/github-distributed-owners/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "github-distributed-owners";
+  version = "0.1.11";
+
+  src = fetchFromGitHub {
+    owner = "andrewring";
+    repo = "github-distributed-owners";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oLRcH1lgRxlYIlyk3bPWO5YmCIq462YUjBjMSPOF7Ic=";
+  };
+
+  cargoHash = "sha256-pt/GoXF/uSU78pZqG8PgFe+tlbwZH2qpGQD7jgC52NM=";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generate GitHub CODEOWNERS files from OWNERS files distributed through the file tree";
+    homepage = "https://github.com/andrewring/github-distributed-owners";
+    changelog = "https://github.com/andrewring/github-distributed-owners/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cameroncuttingedge ];
+    mainProgram = "github-distributed-owners";
+  };
+})
