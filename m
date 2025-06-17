From: "pilz0" <48645439+pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-toolbox: init at 1.8.0
Date: Tue, 17 Jun 2025 14:50:23 +0000
Message-ID: <417565.patch.0dec05fee112@nixpkgs.nixlore.dev>
In-Reply-To: <417565@nixpkgs.nixlore.dev>
References: <417565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417565/commits/0dec05fee112c6f3ab07ba60f61a2e4502db135f
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (2.1.228) with Sonnet 5, used for debugging tests
---
 pkgs/by-name/mc/mcp-toolbox/package.nix | 73 +++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-toolbox/package.nix

diff --git a/pkgs/by-name/mc/mcp-toolbox/package.nix b/pkgs/by-name/mc/mcp-toolbox/package.nix
new file mode 100644
index 000000000000..7973009190fb
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-toolbox/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  stdenv,
+}:
+buildGoModule (finalAttrs: {
+  pname = "mcp-toolbox";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "mcp-toolbox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UlvclBwUM6jsF7z43381gsxW/SLNNwRCS6Ix9pB/05U=";
+    fetchSubmodules = true;
+  };
+
+  postUnpack = ''
+    rm -r source/docs
+  '';
+
+  vendorHash = "sha256-UdMT7LsLcVobyK+bNSLeGki9OichFdoM4D7Isf+Ohpo=";
+
+  proxyVendor = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  # ./tests holds per-source integration suites that need live databases/cloud credentials
+  excludedPackages = [ "./tests" ];
+
+  # some tests need local network access on darwin
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags =
+    let
+      skippedTests =
+        # skip tests that have network issues on MacOS
+        lib.optionals stdenv.hostPlatform.isDarwin [
+          "TestPrebuiltAndCustomTools"
+          "TestDefaultConfigBehavior"
+          "TestIgnoreUnknownToolsFlag"
+          "TestServe"
+          "TestRedirectLoopbackIntegration"
+        ]
+        ++ [
+          "TestSingleEdit"
+        ];
+    in
+    [ "-skip=${builtins.concatStringsSep "|" skippedTests}" ];
+
+  __structuredAttrs = true;
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "Open-source MCP server for databases";
+    homepage = "https://github.com/googleapis/mcp-toolbox";
+    changelog = "https://github.com/googleapis/mcp-toolbox/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pilz ];
+    mainProgram = "mcp-toolbox";
+  };
+})
