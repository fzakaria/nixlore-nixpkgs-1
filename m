From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-get-all: init at 1.4.1
Date: Thu, 22 May 2025 10:40:26 +0000
Message-ID: <409704.patch.1b37ac5f3a45@nixpkgs.nixlore.dev>
In-Reply-To: <409704@nixpkgs.nixlore.dev>
References: <409704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409704/commits/1b37ac5f3a45c9cefc36d74b0e4a1575a508cf79
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-get-all/package.nix | 45 +++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-get-all/package.nix

diff --git a/pkgs/by-name/ku/kubectl-get-all/package.nix b/pkgs/by-name/ku/kubectl-get-all/package.nix
new file mode 100644
index 000000000000..24ce65068f6e
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-get-all/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubectl-get-all";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "stackitcloud";
+    repo = "kubectl-get-all";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fVe9PY5MFX6Yc31dLi6C1bXZ39Em+Piq4EWoQce8srY=";
+  };
+
+  vendorHash = "sha256-ifOKYXgIZcKT1jov5cGBtH3IdZBVBqHO/JNkMlDXops=";
+
+  ldflags = [
+    "-X github.com/stackitcloud/kubectl-get-all/internal/version.Version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/kubectl-get-all $out/bin/kubectl-get_all
+  '';
+
+  versionCheckProgramArg = [ "version" ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Like kubectl get all, but get really all resources";
+    mainProgram = "kubectl-get_all";
+    homepage = "https://github.com/stackitcloud/kubectl-get-all";
+    changelog = "https://github.com/stackitcloud/kubectl-get-all/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.tboerger ];
+  };
+})
