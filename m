From: "embr" <git@liclac.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dco-check: 0.5.0
Date: Tue, 10 Dec 2024 21:18:35 +0000
Message-ID: <364039.patch.aba2deb5ecfa@nixpkgs.nixlore.dev>
In-Reply-To: <364039@nixpkgs.nixlore.dev>
References: <364039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364039/commits/aba2deb5ecfa4577878e53012b261c64e12fe0fa
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dco-check/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/dc/dco-check/package.nix

diff --git a/pkgs/by-name/dc/dco-check/package.nix b/pkgs/by-name/dc/dco-check/package.nix
new file mode 100644
index 000000000000..5cbb3d2ddd01
--- /dev/null
+++ b/pkgs/by-name/dc/dco-check/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "dco-check";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "christophebedard";
+    repo = "dco-check";
+    tag = version;
+    hash = "sha256-ux844Hc1D1CcW6T1M3OYW02NWfU6yyWCimFHFLI4J4o=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+  dependencies = with python3.pkgs; [
+    flake8
+    mypy
+  ];
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Simple DCO check script to be used in any CI";
+    homepage = "https://github.com/christophebedard/dco-check";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ embr ];
+    mainProgram = "dco-check";
+  };
+}
