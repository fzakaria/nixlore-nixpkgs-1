From: "cowboycodr" <kian.p.m.007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sst-opencode: init at 0.0.52
Date: Wed, 11 Jun 2025 18:32:35 +0000
Message-ID: <415913.patch.58d481d79699@nixpkgs.nixlore.dev>
In-Reply-To: <415913@nixpkgs.nixlore.dev>
References: <415913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415913/commits/58d481d79699acbc3ae60f8ea680c0cfad2767d9
X-GitHub-Login: cowboycodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sst-opencode/package.nix | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ss/sst-opencode/package.nix

diff --git a/pkgs/by-name/ss/sst-opencode/package.nix b/pkgs/by-name/ss/sst-opencode/package.nix
new file mode 100644
index 000000000000..beb0319dd6b2
--- /dev/null
+++ b/pkgs/by-name/ss/sst-opencode/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule (finalAttrs: {
+  pname = "sst-opencode";
+  version = "0.0.52";
+
+  src = fetchFromGitHub {
+    owner = "sst";
+    repo = "opencode";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wniGu8EXOI2/sCI7gv2luQgODRdes7tt1CoJ6Gs09ig=";
+  };
+
+  vendorHash = "sha256-pnev0o2/jirTqG67amCeI49XUdMCCulpGq/jYqGqzRY=";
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
+    description = "AI coding agent, built for the terminal.";
+    homepage = "https://github.com/sst/opencode";
+    mainProgram = "opencode";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.cowboycodr ];
+  };
+})
