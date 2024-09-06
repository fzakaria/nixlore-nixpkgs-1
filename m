From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modelscan: init at 0.8.0
Date: Fri, 06 Sep 2024 07:23:49 +0000
Message-ID: <340010.patch.fe8d997294d3@nixpkgs.nixlore.dev>
In-Reply-To: <340010@nixpkgs.nixlore.dev>
References: <340010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340010/commits/fe8d997294d380a3cd966a5913b37b025c8d4053
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Protection against Model Serialization Attacks

https://github.com/protectai/modelscan
---
 pkgs/by-name/mo/modelscan/package.nix | 57 +++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/mo/modelscan/package.nix

diff --git a/pkgs/by-name/mo/modelscan/package.nix b/pkgs/by-name/mo/modelscan/package.nix
new file mode 100644
index 000000000000..9784cd769f9d
--- /dev/null
+++ b/pkgs/by-name/mo/modelscan/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "modelscan";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "protectai";
+    repo = "modelscan";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-G+jBbDiDiQr3E5JuUdNvfIjVpoVCpsDQRoZ7L659BF0=";
+  };
+
+  build-system = with python3.pkgs; [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = with python3.pkgs; [
+    click
+    numpy
+    rich
+    tomlkit
+  ];
+
+  optional-dependencies = with python3.pkgs; {
+    h5py = [ h5py ];
+    # tensorflow = [ tensorflow ];
+  };
+
+  nativeCheckInputs =
+    with python3.pkgs;
+    [
+      dill
+      pytestCheckHook
+    ]
+    ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  # tensorflow doesn0t support Python 3.12
+  doCheck = false;
+
+  pythonImportsCheck = [ "modelscan" ];
+
+  meta = with lib; {
+    description = "Protection against Model Serialization Attacks";
+    homepage = "https://github.com/protectai/modelscan";
+    changelog = "https://github.com/protectai/modelscan/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+    mainProgram = "modelscan";
+  };
+}
