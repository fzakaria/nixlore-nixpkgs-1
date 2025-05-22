From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-rolesum: init at 1.5.6
Date: Thu, 22 May 2025 10:54:18 +0000
Message-ID: <409710.patch.3a6c15cae3b6@nixpkgs.nixlore.dev>
In-Reply-To: <409710@nixpkgs.nixlore.dev>
References: <409710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409710/commits/3a6c15cae3b621b9bbba2ca937eab3279d728756
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-rolesum/package.nix | 41 +++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-rolesum/package.nix

diff --git a/pkgs/by-name/ku/kubectl-rolesum/package.nix b/pkgs/by-name/ku/kubectl-rolesum/package.nix
new file mode 100644
index 000000000000..650d41a3bfa5
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-rolesum/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubectl-rolesum";
+  version = "1.5.6";
+
+  src = fetchFromGitHub {
+    owner = "Ladicle";
+    repo = "kubectl-rolesum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Nj4LyAruyDyX9NR0bTQzuAaLPBZNLeVWilobGlHop/o=";
+  };
+
+  vendorHash = "sha256-nt/GOG4kdUrmOsMnFs6fNwiBZDVXoa7OdwnZsD2cPy8=";
+
+  ldflags = [
+    "-X github.com/Ladicle/kubectl-rolesum/cmd.version=${finalAttrs.version}"
+  ];
+
+  versionCheckProgramArg = [ "--version" ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Summarize Kubernetes RBAC roles for the specified subjects";
+    mainProgram = "kubectl-rolesum";
+    homepage = "https://github.com/Ladicle/kubectl-rolesum";
+    changelog = "https://github.com/Ladicle/kubectl-rolesum/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.tboerger ];
+  };
+})
