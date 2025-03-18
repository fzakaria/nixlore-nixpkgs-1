From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitfourchette: init at 1.2.1
Date: Tue, 18 Mar 2025 20:41:29 +0000
Message-ID: <391076.patch.d0a2c88e9cc5@nixpkgs.nixlore.dev>
In-Reply-To: <391076@nixpkgs.nixlore.dev>
References: <391076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391076/commits/d0a2c88e9cc589f77eda38ca2e7ad60ec6d61ef5
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitfourchette/package.nix | 44 +++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitfourchette/package.nix

diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
new file mode 100644
index 000000000000..ec23e8a0e1fb
--- /dev/null
+++ b/pkgs/by-name/gi/gitfourchette/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "gitfourchette";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jorio";
+    repo = "gitfourchette";
+    tag = "v${version}";
+    hash = "sha256-VOVwg590e/j8HwM5fy6T8Y9yccsFk8ps0NzYD1muSEo=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+    python3Packages.wheel
+  ];
+
+  dependencies = with python3Packages; [
+    pygit2
+    pyside6
+    pygments
+    psutil
+  ];
+
+
+  pythonImportsCheck = [
+    "gitfourchette"
+  ];
+
+  meta = {
+    description = "The comfortable Git UI for Linux";
+    homepage = "https://github.com/jorio/gitfourchette";
+    changelog = "https://github.com/jorio/gitfourchette/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ pasqui23 ];
+    mainProgram = "gitfourchette";
+  };
+}
