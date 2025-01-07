From: "Johan Larsson" <jolars@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snakefmt: init at 0.10.2
Date: Tue, 07 Jan 2025 12:33:50 +0000
Message-ID: <371774.patch.d810e9e93662@nixpkgs.nixlore.dev>
In-Reply-To: <371774@nixpkgs.nixlore.dev>
References: <371774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371774/commits/d810e9e936624d5f3d3e0acb5cca43f7853896b6
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snakefmt/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/sn/snakefmt/package.nix

diff --git a/pkgs/by-name/sn/snakefmt/package.nix b/pkgs/by-name/sn/snakefmt/package.nix
new file mode 100644
index 000000000000..ba565b5c20b3
--- /dev/null
+++ b/pkgs/by-name/sn/snakefmt/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3,
+  fetchPypi,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "snakefmt";
+  version = "0.10.2";
+  pyproject = true;
+
+  disabled = python3.pythonOlder "3.8.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-QoalkDtm2n5SdjxegYTaTtyVETt1j0RIUogE+1T5t1o=";
+  };
+
+  build-system = [ python3.pkgs.poetry-core ];
+
+  dependencies = with python3.pkgs; [
+    black
+    click
+    importlib-metadata
+    toml
+  ];
+
+  pythonImportsCheck = [ "snakefmt" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Uncompromising Snakemake code formatter";
+    homepage = "https://pypi.org/project/snakefmt/";
+    changelog = "https://github.com/snakemake/snakefmt/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jolars ];
+    mainProgram = "snakefmt";
+  };
+}
