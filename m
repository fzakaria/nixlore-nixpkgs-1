From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] style50: init at 2.10.4
Date: Fri, 30 May 2025 17:46:37 +0000
Message-ID: <412428.patch.4512fb86b894@nixpkgs.nixlore.dev>
In-Reply-To: <412428@nixpkgs.nixlore.dev>
References: <412428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412428/commits/4512fb86b894f5e28996c88f9c6144e4042df2fa
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/st/style50/package.nix | 68 +++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/st/style50/package.nix

diff --git a/pkgs/by-name/st/style50/package.nix b/pkgs/by-name/st/style50/package.nix
new file mode 100644
index 000000000000..034f7428aa4e
--- /dev/null
+++ b/pkgs/by-name/st/style50/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  libclang,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "style50";
+  version = "2.10.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cs50";
+    repo = "style50";
+    tag = "v${version}";
+    hash = "sha256-59V3QZMYH5edBXv1GNdoaQxerDfKmLKUZ7VL3cvDvuE=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    autopep8
+    icdiff
+    jinja2
+    jsbeautifier
+    pycodestyle
+    python-magic
+    termcolor
+  ];
+
+  preFixup = ''
+    makeWrapperArgs+=(--prefix PATH : ${
+      lib.makeBinPath [
+        libclang # clang-format
+      ]
+    })
+  '';
+
+  pythonRelaxDeps = [
+    "pycodestyle"
+  ];
+
+  pythonRemoveDeps = [
+    "clang-format"
+  ];
+
+  pythonImportsCheck = [ "style50" ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  # no python tests
+
+  meta = {
+    description = "Tool for checking code against the CS50 style guide";
+    homepage = "https://cs50.readthedocs.io/style50/";
+    downloadPage = "https://github.com/cs50/style50";
+    changelog = "https://github.com/cs50/style50/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "style50";
+  };
+}
