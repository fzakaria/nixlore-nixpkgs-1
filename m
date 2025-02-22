From: "bakito" <github@bakito.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubexporter: init at 0.6.3
Date: Sat, 22 Feb 2025 09:03:00 +0000
Message-ID: <384179.patch.1df8cc80419e@nixpkgs.nixlore.dev>
In-Reply-To: <384179@nixpkgs.nixlore.dev>
References: <384179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384179/commits/1df8cc80419e904d28c0271d675d96801cf87f20
X-GitHub-Login: bakito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: bakito <github@bakito.ch>
---
 pkgs/by-name/ku/kubexporter/package.nix | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubexporter/package.nix

diff --git a/pkgs/by-name/ku/kubexporter/package.nix b/pkgs/by-name/ku/kubexporter/package.nix
new file mode 100644
index 000000000000..893aebb476a5
--- /dev/null
+++ b/pkgs/by-name/ku/kubexporter/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "kubexporter";
+  version = "0.6.3";
+
+  src = fetchFromGitHub {
+    owner = "bakito";
+    repo = "kubexporter";
+    tag = "v${version}";
+    hash = "sha256-9TtoACuX6dEcoWX246a5PofEIksB5KnxzRjdk/HV/Ww=";
+  };
+
+  vendorHash = "sha256-SWStAW5XkZGM57ZoxrVdxM7vtmZpSPkByrhFREHqfW0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/bakito/kubexporter/version.Version=${version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for exporting Kubernetes resources as YAML or JSON files";
+    homepage = "https://github.com/bakito/kubexporter";
+    changelog = "https://github.com/bakito/kubexporter/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bakito ];
+    mainProgram = "kubexporter";
+  };
+}
