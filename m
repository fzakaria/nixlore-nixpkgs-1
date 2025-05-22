From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-whoami: init at 0.0.46
Date: Thu, 22 May 2025 10:54:42 +0000
Message-ID: <409713.patch.f488fe187aa9@nixpkgs.nixlore.dev>
In-Reply-To: <409713@nixpkgs.nixlore.dev>
References: <409713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409713/commits/f488fe187aa9821bce7508ce26fecf58ea07c625
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-whoami/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-whoami/package.nix

diff --git a/pkgs/by-name/ku/kubectl-whoami/package.nix b/pkgs/by-name/ku/kubectl-whoami/package.nix
new file mode 100644
index 000000000000..6901a5af8246
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-whoami/package.nix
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
+  pname = "kubectl-whoami";
+  version = "0.0.46";
+
+  src = fetchFromGitHub {
+    owner = "rajatjindal";
+    repo = "kubectl-whoami";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Az8H0JL1DkFDj1qhm5lo8Vy5GyP6ubObBqZWHpNm+UQ=";
+  };
+
+  vendorHash = "sha256-RyeTTtJpnrpIhcfJrrmDP9TiTrwiTHlh4xjskaxG1Go=";
+
+  ldflags = [
+    "-X github.com/rajatjindal/kubectl-whoami/pkg/cmd.Version=${finalAttrs.version}"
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
+    description = "Get the subject name using the effective kubeconfig";
+    mainProgram = "kubectl-whoami";
+    homepage = "https://github.com/rajatjindal/kubectl-whoami";
+    changelog = "https://github.com/rajatjindal/kubectl-whoami/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.tboerger ];
+  };
+})
