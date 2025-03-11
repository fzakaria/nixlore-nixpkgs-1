From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] smpmgr: init at 0.12.0
Date: Tue, 11 Mar 2025 23:12:11 +0000
Message-ID: <389115.patch.c4f3b5762e18@nixpkgs.nixlore.dev>
In-Reply-To: <389115@nixpkgs.nixlore.dev>
References: <389115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389115/commits/c4f3b5762e18add70c11d8db0a9a2673e75d896a
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/by-name/sm/smpmgr/package.nix | 56 ++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/sm/smpmgr/package.nix

diff --git a/pkgs/by-name/sm/smpmgr/package.nix b/pkgs/by-name/sm/smpmgr/package.nix
new file mode 100644
index 000000000000..a7c6be3a41f7
--- /dev/null
+++ b/pkgs/by-name/sm/smpmgr/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "smpmgr";
+  version = "0.12.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "intercreate";
+    repo = "smpmgr";
+    tag = version;
+    hash = "sha256-HNL9e3D/uZwJI0d4escbhe51zKH7hBFAnCGZZuZdla4=";
+  };
+
+  build-system = with python3Packages; [
+    poetry-core
+    poetry-dynamic-versioning
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    readchar
+    smpclient
+    typer
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  pythonRelaxDeps = [
+    "typer"
+    "smpclient"
+  ];
+
+  versionCheckProgramArg = [ "--version" ];
+
+  pythonImportsCheck = [
+    "smpmgr"
+  ];
+
+  meta = {
+    description = "Simple Management Protocol (SMP) Manager for remotely managing MCU firmware";
+    homepage = "https://github.com/intercreate/smpmgr";
+    changelog = "https://github.com/intercreate/smpmgr/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ otavio ];
+    mainProgram = "smpmgr";
+  };
+}
