From: "Preston Hager" <preston@hagerfamily.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] lintrunner: init at 0.12.7
Date: Mon, 27 Jan 2025 20:52:18 +0000
Message-ID: <377405.patch.b01f4fdd5f01@nixpkgs.nixlore.dev>
In-Reply-To: <377405@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405/commits/b01f4fdd5f01ef69409fbe3f55baaeb5932d43db
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/suo/lintrunner upstream. Package is listed
in PyPI already at https://pypi.org/project/lintrunner/.
Built using buildPythonApplication with maturin (rust) build system.
---
 pkgs/by-name/li/lintrunner/package.nix | 53 ++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/li/lintrunner/package.nix

diff --git a/pkgs/by-name/li/lintrunner/package.nix b/pkgs/by-name/li/lintrunner/package.nix
new file mode 100644
index 000000000000..acadebbe747e
--- /dev/null
+++ b/pkgs/by-name/li/lintrunner/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  rustc,
+  python,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "lintrunner";
+  version = "0.12.7";
+  pyproject = true;
+
+  # NOTE: there is a PR open on the upstream repository for the Cargo.lock file.
+  # After that is merged we can change the owner and rev to the upstream
+  # repository instead of a fork.
+  src = fetchFromGitHub {
+    owner = "PrestonHager";
+    repo = "lintrunner";
+    tag = "v${version}";
+    hash = "sha256-CYSNEDT9RO7bnVW8zcDDJOva4GOKGMNs1CcU//IbBrc=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    hash = "sha256-dv/CznOB/VFx1PM+cYmdHuiK7d8z/HUQbDt5iy5LUTI=";
+  };
+
+  # Adding maturninBuildHook will automatically build and install the executable
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+  ];
+
+  build-system = [ rustPlatform.maturinBuildHook ];
+
+  meta = {
+    description = "Tool that runs linters";
+    longDescription = ''
+      Runs linters by deciding which files need to be linted, invoking linters
+      according to a common protocol, and gathering results and presenting them
+      to users.
+    '';
+    homepage = "https://github.com/suo/lintrunner";
+    changelog = "https://github.com/suo/lintrunner/releases/tag/v${version}";
+    mainProgram = "lintrunner";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ prestonhager ];
+  };
+}
