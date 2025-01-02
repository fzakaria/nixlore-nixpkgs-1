From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phase-cli: init at 1.18.6
Date: Thu, 02 Jan 2025 17:28:16 +0000
Message-ID: <370308.patch.cd464e4736d8@nixpkgs.nixlore.dev>
In-Reply-To: <370308@nixpkgs.nixlore.dev>
References: <370308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370308/commits/cd464e4736d8be4c328273eb02a4997c951e59b5
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

phase-cli: add versionCheckProgram

phase-cli: add pytestChecks

phase-cli: update
---
 pkgs/by-name/ph/phase-cli/package.nix | 58 +++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ph/phase-cli/package.nix

diff --git a/pkgs/by-name/ph/phase-cli/package.nix b/pkgs/by-name/ph/phase-cli/package.nix
new file mode 100644
index 000000000000..09468486e16c
--- /dev/null
+++ b/pkgs/by-name/ph/phase-cli/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "phase-cli";
+  version = "1.18.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "phasehq";
+    repo = "cli";
+    tag = "v${version}";
+    hash = "sha256-4DvvTIXTV10euFSFpULcomrAhfZbOBZ0MKb5oR9GX64=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    keyring
+    questionary
+    cffi
+    requests
+    pynacl
+    rich
+    pyyaml
+    toml
+    python-hcl2
+  ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+    python3Packages.pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "tests/*.py"
+  ];
+
+  pythonRelaxDeps = true;
+
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
+    description = "Securely manage and sync environment variables with Phase";
+    homepage = "https://github.com/phasehq/cli";
+    changelog = "https://github.com/phasehq/cli/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "phase";
+  };
+}
