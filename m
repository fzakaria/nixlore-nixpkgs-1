From: "Sibi Prabakaran" <sibi@psibi.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tombi: init at 0.4.9
Date: Thu, 19 Jun 2025 04:59:14 +0000
Message-ID: <418057.patch.407ff82478b2@nixpkgs.nixlore.dev>
In-Reply-To: <418057@nixpkgs.nixlore.dev>
References: <418057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418057/commits/407ff82478b2559ad1bea7e509cabe77a037082e
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides a TOML language server. More details at
https://tombi-toml.github.io/tombi/
---
 pkgs/by-name/to/tombi/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/to/tombi/package.nix

diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
new file mode 100644
index 000000000000..f6a9a8e01d01
--- /dev/null
+++ b/pkgs/by-name/to/tombi/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tombi";
+  version = "0.4.9";
+
+  src = fetchFromGitHub {
+    owner = "tombi-toml";
+    repo = "tombi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2516aT6zaI5bntjjJ/p/yk0gWW6fzixQx5ESs29aS6Q=";
+  };
+
+  # Tests relies on the presence of network
+  doCheck = false;
+  cargoBuildFlags = [ "--package tombi-cli" ];
+  cargoHash = "sha256-cVj0dL9vGVm3WPQ5IA2LDxDLHia5T+pLi6rTQxAqoC4=";
+
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'version = "0.0.0-dev"' 'version = "${finalAttrs.version}"'
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "TOML Formatter / Linter / Language Server";
+    homepage = "https://github.com/tombi-toml/tombi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ psibi ];
+    mainProgram = "tombi";
+  };
+})
