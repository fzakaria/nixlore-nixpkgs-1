From: "Pedro Mendes" <pedrohrmendes@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iwe: init at 0.0.17
Date: Wed, 05 Feb 2025 02:56:40 +0000
Message-ID: <379477.patch.dde19949debe@nixpkgs.nixlore.dev>
In-Reply-To: <379477@nixpkgs.nixlore.dev>
References: <379477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379477/commits/dde19949debe8b0fa3592fd0070301500033195c
X-GitHub-Login: phrmendes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwe/package.nix | 40 +++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/iw/iwe/package.nix

diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
new file mode 100644
index 000000000000..57e377a17404
--- /dev/null
+++ b/pkgs/by-name/iw/iwe/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "iwe";
+  version = "0.0.17";
+
+  src = fetchFromGitHub {
+    owner = "iwe-org";
+    repo = "iwe";
+    tag = "iwe-v${version}";
+    hash = "sha256-eE84KzYJTJ39UDQt3VZpSIba/P+7VFR9K6+MSMlg0Wc=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-K8RxVYHh0pStQyHMiLLeUakAoK1IMoUtCNg70/NfDiI=";
+
+  cargoBuildFlags = [
+    "--package=iwe"
+    "--package=iwes"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Personal knowledge management system (editor plugin & command line utility)";
+    homepage = "https://iwe.md/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ phrmendes ];
+    mainProgram = "iwe";
+  };
+}
