From: "zestsystem" <mk337337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: init at 0.0.34
Date: Mon, 28 Apr 2025 06:42:13 +0000
Message-ID: <402453.patch.090aa2849a8b@nixpkgs.nixlore.dev>
In-Reply-To: <402453@nixpkgs.nixlore.dev>
References: <402453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402453/commits/090aa2849a8bbe4aed4ecbe67d4263e93cb5023d
X-GitHub-Login: zestsystem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/op/opencode/package.nix

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
new file mode 100644
index 000000000000..ec087044dc0d
--- /dev/null
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "opencode";
+  version = "0.0.34";
+
+  src = fetchFromGitHub {
+    owner = "opencode-ai";
+    repo = "opencode";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EaspkL0TEBJEUU3f75EhZ4BOIvbneUKnTNeNGhJdjYE=";
+  };
+
+  vendorHash = "sha256-cFzkMunPkGQDFhQ4NQZixc5z7JCGNI7eXBn826rWEvk=";
+
+  checkFlags =
+    let
+      skippedTests = [
+        # permission denied
+        "TestBashTool_Run"
+        "TestSourcegraphTool_Run"
+        "TestLsTool_Run"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
+  meta = {
+    description = "Powerful terminal-based AI assistant providing intelligent coding assistance";
+    homepage = "https://github.com/opencode-ai/opencode";
+    mainProgram = "opencode";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      zestsystem
+    ];
+  };
+})
