From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spiffe-helper: init at 0.10.0
Date: Thu, 19 Jun 2025 18:22:44 +0000
Message-ID: <418222.patch.c62d6420a2ae@nixpkgs.nixlore.dev>
In-Reply-To: <418222@nixpkgs.nixlore.dev>
References: <418222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418222/commits/c62d6420a2ae46214f90764878410fb37fb82a50
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spiffe-helper/package.nix | 47 +++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/sp/spiffe-helper/package.nix

diff --git a/pkgs/by-name/sp/spiffe-helper/package.nix b/pkgs/by-name/sp/spiffe-helper/package.nix
new file mode 100644
index 000000000000..396566145f57
--- /dev/null
+++ b/pkgs/by-name/sp/spiffe-helper/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "spiffe-helper";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "spiffe";
+    repo = "spiffe-helper";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nakwTJBE8ICuRCmG+pjh1gZVFIXSOgsxTDjEeBrwufE=";
+  };
+
+  vendorHash = "sha256-sAcmJNry3nuWyzt0Ee05JjROR/pDXxu2NVmltotSD0U=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  preCheck = ''
+    patchShebangs pkg/sidecar/sidecar_test.sh
+  '';
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # no version output
+    $out/bin/${finalAttrs.meta.mainProgram} -h
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Retrieve and manage SVIDs on behalf of a workload";
+    homepage = "https://github.com/spiffe/spiffe-helper";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jk ];
+    mainProgram = "spiffe-helper";
+  };
+})
