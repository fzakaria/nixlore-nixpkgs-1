From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] check50: init at 3.3.11
Date: Sun, 25 May 2025 20:05:49 +0000
Message-ID: <410911.patch.201195910615@nixpkgs.nixlore.dev>
In-Reply-To: <410911@nixpkgs.nixlore.dev>
References: <410911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410911/commits/201195910615a750300a5036e92f8f812aa0fd89
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ch/check50/package.nix | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ch/check50/package.nix

diff --git a/pkgs/by-name/ch/check50/package.nix b/pkgs/by-name/ch/check50/package.nix
new file mode 100644
index 000000000000..4651da8a8150
--- /dev/null
+++ b/pkgs/by-name/ch/check50/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "check50";
+  version = "3.3.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cs50";
+    repo = "check50";
+    tag = "v${version}";
+    hash = "sha256-+qyEMzAJG/fyIqj+0mk0HTxTlQk6sHZhvmfd9Hgj/aw=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    attrs
+    beautifulsoup4
+    jinja2
+    lib50
+    packaging
+    pexpect
+    pyyaml
+    requests
+    setuptools # required for import pkg_resources
+    termcolor
+  ];
+
+  pythonImportsCheck = [ "check50" ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  # no python tests
+
+  meta = {
+    description = "Testing tool for checking student CS50 code";
+    homepage = "https://cs50.readthedocs.io/projects/check50/en/latest/";
+    downloadPage = "https://github.com/cs50/check50";
+    changelog = "https://github.com/cs50/check50/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "check50";
+  };
+}
