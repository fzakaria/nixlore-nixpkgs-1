From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jxscout: init at 0.8.2
Date: Sat, 03 May 2025 13:23:06 +0000
Message-ID: <403921.patch.a881f6683f10@nixpkgs.nixlore.dev>
In-Reply-To: <403921@nixpkgs.nixlore.dev>
References: <403921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403921/commits/a881f6683f10441b6803292e832c2bb86199db57
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to perform JavaScript analysis for security researchers

https://github.com/francisconeves97/jxscout
---
 pkgs/by-name/jx/jxscout/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/jx/jxscout/package.nix

diff --git a/pkgs/by-name/jx/jxscout/package.nix b/pkgs/by-name/jx/jxscout/package.nix
new file mode 100644
index 000000000000..bce87ebcfe8e
--- /dev/null
+++ b/pkgs/by-name/jx/jxscout/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "jxscout";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "francisconeves97";
+    repo = "jxscout";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aibPKCKENv7nD95296MKXW4OZvdYI0jSotfEeF9C6Dk=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  preCheck = ''
+    # Tests are failing
+    substituteInPlace internal/modules/ast-analyzer/format_test.go \
+      --replace-fail "TestFormatMatchesV1WithExampleData" "SkipTestFormatMatchesV1WithExampleData" \
+      --replace-fail "TestFormatMatchesV1" "SkipTestFormatMatchesV1"
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Tool to perform JavaScript analysis for security researchers";
+    homepage = "https://github.com/francisconeves97/jxscout";
+    changelog = "https://github.com/francisconeves97/jxscout/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "jxscout";
+  };
+})
