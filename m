From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bento: init at 1.4.1
Date: Sat, 25 Jan 2025 20:58:26 +0000
Message-ID: <376799.patch.d0d0c1a2ed4a@nixpkgs.nixlore.dev>
In-Reply-To: <376799@nixpkgs.nixlore.dev>
References: <376799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376799/commits/d0d0c1a2ed4a7445edb86b00f1deae6831fe81c8
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bento: mark darwin as broken

bento: update to use versionCheckHook

bento: update
---
 pkgs/by-name/be/bento/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/be/bento/package.nix

diff --git a/pkgs/by-name/be/bento/package.nix b/pkgs/by-name/be/bento/package.nix
new file mode 100644
index 000000000000..9d2f51a3be7b
--- /dev/null
+++ b/pkgs/by-name/be/bento/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "bento";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "warpstreamlabs";
+    repo = "bento";
+    tag = "v${version}";
+    hash = "sha256-ukmmmvc5CWctDO+YaW/PiqWizfXtgbcMlIK6PjhxMm4=";
+  };
+
+  vendorHash = "sha256-G67i4tZoevlrj+LhjCoHReoWkIZUQVt4YBavmj+h2OI=";
+
+  subPackages = [
+    "cmd/bento"
+    "cmd/serverless/bento-lambda"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/warpstreamlabs/bento/internal/cli.Version=${version}"
+    "-X main.Version=${version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "High performance and resilient stream processor";
+    homepage = "https://warpstreamlabs.github.io/bento/";
+    changelog = "https://github.com/warpstreamlabs/bento/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "bento";
+    badPlatforms = [
+      # cannot find module providing package github.com/microsoft/gocosmos
+      lib.systems.inspect.patterns.isDarwin
+    ];
+  };
+}
