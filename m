From: "Henri Peurasaari" <henri.peurasaari@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmc-cli: init at 1.1.2
Date: Fri, 04 Jul 2025 09:18:15 +0000
Message-ID: <422351.patch.903e696f0796@nixpkgs.nixlore.dev>
In-Reply-To: <422351@nixpkgs.nixlore.dev>
References: <422351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422351/commits/903e696f079666815082ce3afa5c3543d8dc9993
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command line interface for TMC, for use with MOOC and University of
Helsinki courses.
---
 pkgs/by-name/tm/tmc-cli/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/tm/tmc-cli/package.nix

diff --git a/pkgs/by-name/tm/tmc-cli/package.nix b/pkgs/by-name/tm/tmc-cli/package.nix
new file mode 100644
index 000000000000..03ec3a00e500
--- /dev/null
+++ b/pkgs/by-name/tm/tmc-cli/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tmc-cli";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "rage";
+    repo = "tmc-cli-rust";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C7X+XTOqquqf/W29+A4wUUl6aDZYLlc5XokkIOrCbp0=";
+  };
+
+  cargoHash = "sha256-2KoHKTN1Jvyvk9ravi0a9D+RIFYa1KmHLJQzKT2iP9A=";
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "CLI for using the TestMyCode programming assignment evaluator";
+    homepage = "https://github.com/rage/tmc-cli-rust";
+    changelog = "https://github.com/rage/tmc-cli-rust/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hekazu ];
+    mainProgram = "tmc";
+  };
+})
