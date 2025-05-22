From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-pexec: init at 0.4.1
Date: Thu, 22 May 2025 10:54:02 +0000
Message-ID: <409708.patch.0b4b8f8eaf55@nixpkgs.nixlore.dev>
In-Reply-To: <409708@nixpkgs.nixlore.dev>
References: <409708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409708/commits/0b4b8f8eaf55537faa8c84f715c0bda825fb71ae
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-pexec/package.nix | 48 +++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-pexec/package.nix

diff --git a/pkgs/by-name/ku/kubectl-pexec/package.nix b/pkgs/by-name/ku/kubectl-pexec/package.nix
new file mode 100644
index 000000000000..11de0be11a9e
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-pexec/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubectl-pexec";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "ssup2";
+    repo = "kpexec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WW3qI9D7+DtEsRJbKptw0sbgZMLIUgJd7ar1tmvd8C8=";
+  };
+
+  vendorHash = "sha256-HmRwez3NFSF97Dc6fD/Tt78qNDjovkhlfqloYo2qG68=";
+
+  subPackages = [ "cmd/kpexec" ];
+
+  ldflags = [
+    "-X github.com/ssup2/kpexec/pkg/cmd/kpexec.version=${finalAttrs.version}"
+    "-X github.com/ssup2/kpexec/pkg/cmd/kpexec.build=kubectlPlugin"
+  ];
+
+  postInstall = ''
+    mv $out/bin/kpexec $out/bin/kubectl-pexec
+  '';
+
+  versionCheckProgramArg = [ "--version" ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Execute process with privileges in a pod";
+    mainProgram = "kubectl-pexec";
+    homepage = "https://github.com/ssup2/kpexec";
+    changelog = "https://github.com/ssup2/kpexec/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.tboerger ];
+  };
+})
