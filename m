From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] h5glance: init at 0.9
Date: Wed, 19 Feb 2025 14:50:14 +0000
Message-ID: <383403.patch.fc59b1b651d4@nixpkgs.nixlore.dev>
In-Reply-To: <383403@nixpkgs.nixlore.dev>
References: <383403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383403/commits/fc59b1b651d45ec1a76cd1724f3f625c6474c929
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/European-XFEL/h5glance
---
 pkgs/by-name/h5/h5glance/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/h5/h5glance/package.nix

diff --git a/pkgs/by-name/h5/h5glance/package.nix b/pkgs/by-name/h5/h5glance/package.nix
new file mode 100644
index 000000000000..bd4e7153b0ed
--- /dev/null
+++ b/pkgs/by-name/h5/h5glance/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "h5glance";
+  version = "0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "European-XFEL";
+    repo = "h5glance";
+    tag = version;
+    hash = "sha256-20gSaNZrH3AeFTGLho6sbWljfqln9SQEVdvEVe/WaYY=";
+  };
+
+  build-system = [
+    python3.pkgs.flit-core
+  ];
+
+  dependencies = with python3.pkgs; [
+    h5py
+    htmlgen
+  ];
+
+  nativeCheckInputs = [
+    python3.pkgs.pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "h5glance"
+  ];
+
+  meta = {
+    description = "Explore HDF5 files in terminal & HTML views";
+    homepage = "https://github.com/European-XFEL/h5glance";
+    changelog = "https://github.com/European-XFEL/h5glance/blob/${src.rev}/CHANGES.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    mainProgram = "h5glance";
+  };
+}
