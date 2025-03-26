From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] python313Packages.protoletariat: init at 3.3.10
Date: Wed, 26 Mar 2025 01:31:34 +0000
Message-ID: <393261.patch.2032eb494280@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/2032eb4942807048cb41377af3f72a188bff51e6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

protoletariat
---
 .../python-modules/protoletariat/default.nix  | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/protoletariat/default.nix

diff --git a/pkgs/development/python-modules/protoletariat/default.nix b/pkgs/development/python-modules/protoletariat/default.nix
new file mode 100644
index 000000000000..721f90d3c927
--- /dev/null
+++ b/pkgs/development/python-modules/protoletariat/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  astunparse,
+  grpcio-tools,
+  click,
+  pkgs,
+  protobuf,
+  mypy-protobuf,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+buildPythonPackage rec {
+  pname = "protoletariat";
+  version = "3.3.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cpcloud";
+    repo = "protoletariat";
+    tag = version;
+    hash = "sha256-oaZmgen/7WkX+nNuphrcyniL7Z/OaeqlcnbCnqR5h0w=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    astunparse
+    click
+    grpcio-tools
+    protobuf
+  ];
+
+  pythonRelaxDeps = [
+    "protobuf"
+  ];
+
+  postPatch = ''
+    substituteInPlace protoletariat/__main__.py \
+      --replace-fail 'default="protoc",' 'default="${lib.getExe' pkgs.protobuf "protoc"}",'
+  '';
+
+  pythonImportsCheck = [ "protoletariat" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+    mypy-protobuf
+  ];
+
+  meta = {
+    description = "Python protocol buffers for the rest of us";
+    changelog = "https://github.com/cpcloud/protoletariat/blob/${version}/CHANGELOG.md";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 355a7214a19d..e9d4818d3599 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12048,6 +12048,8 @@ self: super: with self; {
     inherit (pkgs.__splicedPackages) protobuf;
   };
 
+  protoletariat = callPackage ../development/python-modules/protoletariat { };
+
   proton-client = callPackage ../development/python-modules/proton-client { };
 
   proton-core = callPackage ../development/python-modules/proton-core { };
