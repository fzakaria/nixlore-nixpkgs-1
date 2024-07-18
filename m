From: "Jeidnx" <jeidnx@domainhier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jinja-lsp: init at 0.1.81
Date: Thu, 18 Jul 2024 10:34:30 +0000
Message-ID: <328144.patch.b07d6ee28f64@nixpkgs.nixlore.dev>
In-Reply-To: <328144@nixpkgs.nixlore.dev>
References: <328144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328144/commits/b07d6ee28f64240098124fd5c5a9970010987de5
X-GitHub-Login: Jeidnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jinja-lsp/package.nix | 31 +++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ji/jinja-lsp/package.nix

diff --git a/pkgs/by-name/ji/jinja-lsp/package.nix b/pkgs/by-name/ji/jinja-lsp/package.nix
new file mode 100644
index 000000000000..b16b858a4f77
--- /dev/null
+++ b/pkgs/by-name/ji/jinja-lsp/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+let
+  version = "0.1.81";
+  versionString = "v{$version}";
+in
+rustPlatform.buildRustPackage {
+  inherit version;
+  pname = "jinja-lsp";
+
+  src = fetchFromGitHub {
+    owner = "uros-5";
+    repo = "jinja-lsp";
+    rev = versionString;
+    hash = "sha256-6qv1w48tjcBmZzZpeahBsrMgFhKw9sTzvR2A8qeIIGo=";
+  };
+
+  cargoHash = "sha256-F+Gof+muTsQ4V465dW27U51ZsbD7smycY+P2WAeKGLs=";
+
+  meta = {
+    homepage = "https://github.com/uros-5/jinja-lsp";
+    description = "Language Server for jinja";
+    changelog = "https://github.com/uros-5/jinja-lsp/releases/tag/${versionString}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jeidnx ];
+    mainProgram = "jinja-lsp";
+  };
+}
