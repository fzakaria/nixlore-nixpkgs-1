From: "Peter Lehmann" <xgwq@xnee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudprober: init at 1.14.0
Date: Tue, 13 May 2025 18:04:59 +0000
Message-ID: <406810.patch.f62a8d4db894@nixpkgs.nixlore.dev>
In-Reply-To: <406810@nixpkgs.nixlore.dev>
References: <406810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406810/commits/f62a8d4db894cb987d7beecb015e0e6621877f84
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudprober/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloudprober/package.nix

diff --git a/pkgs/by-name/cl/cloudprober/package.nix b/pkgs/by-name/cl/cloudprober/package.nix
new file mode 100644
index 000000000000..4b3d3d430651
--- /dev/null
+++ b/pkgs/by-name/cl/cloudprober/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "cloudprober";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "cloudprober";
+    repo = "cloudprober";
+    tag = "v${version}";
+    hash = "sha256-t32mALyxtapPSzf/pNG0MGS2jjq0Dwm31qQZAlZI5zE=";
+  };
+
+  vendorHash = "sha256-u/glcoLlNXDEWFblnuvRHK9mUNCXTsfcWR+FDsJeOOA=";
+
+  checkFlags =
+    let
+      # Skip tests that require network access
+      skippedTests = [
+        "TestSaveProbesConfig"
+        "TestRunProbeRealICMP"
+        "TestMultipleTargetsMultipleRequests"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  meta = {
+    description = "Monitor availability and performance of various components of your system";
+    homepage = "https://cloudprober.org/";
+    changelog = "https://github.com/cloudprober/cloudprober/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ xgwq ];
+    mainProgram = "cloudprober";
+  };
+}
