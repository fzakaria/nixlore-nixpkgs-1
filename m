From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-slice: init at 1.4.2
Date: Thu, 22 May 2025 10:54:25 +0000
Message-ID: <409711.patch.24fd98076d37@nixpkgs.nixlore.dev>
In-Reply-To: <409711@nixpkgs.nixlore.dev>
References: <409711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409711/commits/24fd98076d37fe5015aaf05880793039e1bb2603
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-slice/package.nix | 41 +++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-slice/package.nix

diff --git a/pkgs/by-name/ku/kubectl-slice/package.nix b/pkgs/by-name/ku/kubectl-slice/package.nix
new file mode 100644
index 000000000000..b867fbd6c2f1
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-slice/package.nix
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
+  pname = "kubectl-slice";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "patrickdappollonio";
+    repo = "kubectl-slice";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C9YxMP9MCKJXh3wQ1JoilpzI3nIH3LnsTeVPMzri5h8=";
+  };
+
+  vendorHash = "sha256-Lly8gGLkpBAT+h1TJNkt39b5CCrn7xuVqrOjl7RWX7w=";
+
+  ldflags = [
+    "-X main.version=${finalAttrs.version}"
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
+    description = "Split Kubernetes files into smaller files";
+    mainProgram = "kubectl-slice";
+    homepage = "https://github.com/patrickdappollonio/kubectl-slice";
+    changelog = "https://github.com/patrickdappollonio/kubectl-slice/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.tboerger ];
+  };
+})
