From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.yargc: init at 1.1.2
Date: Sun, 06 Jul 2025 17:41:39 +0000
Message-ID: <422982.patch.0e80b47e2f65@nixpkgs.nixlore.dev>
In-Reply-To: <422982@nixpkgs.nixlore.dev>
References: <422982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422982/commits/0e80b47e2f6520dd6cfad5ef178f3d6f3b43539b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/yagrc/default.nix          | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/yagrc/default.nix

diff --git a/pkgs/development/python-modules/yagrc/default.nix b/pkgs/development/python-modules/yagrc/default.nix
new file mode 100644
index 000000000000..885973956df7
--- /dev/null
+++ b/pkgs/development/python-modules/yagrc/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  setuptools-scm,
+  grpcio,
+  grpcio-reflection,
+  protobuf,
+  pytestCheckHook,
+  pytest-grpc,
+}:
+
+buildPythonPackage rec {
+  pname = "yagrc";
+  version = "1.1.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "sparky8512";
+    repo = "yagrc";
+    tag = "v${version}";
+    hash = "sha256-nqUzDJfLsI8n8UjfCuOXRG6T8ibdN6fSGPPxm5RJhQk=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    grpcio
+    grpcio-reflection
+    protobuf
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-grpc
+  ];
+
+  # tests fail due to pytest-grpc compatibility issues with newer grpcio versions
+  doCheck = false;
+
+  pythonImportsCheck = [ "yagrc" ];
+
+  meta = {
+    description = "Yet another gRPC reflection client";
+    homepage = "https://github.com/sparky8512/yagrc";
+    changelog = "https://github.com/sparky8512/yagrc/releases";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4e739e70e5b..b56d9758064c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19735,6 +19735,8 @@ self: super: with self; {
 
   yacs = callPackage ../development/python-modules/yacs { };
 
+  yagrc = callPackage ../development/python-modules/yagrc { };
+
   yalesmartalarmclient = callPackage ../development/python-modules/yalesmartalarmclient { };
 
   yalexs = callPackage ../development/python-modules/yalexs { };
