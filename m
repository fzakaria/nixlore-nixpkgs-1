From: "coastalwhite" <me@gburghoorn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.grpc-stubs: init at 1.53.0.5
Date: Fri, 25 Apr 2025 18:31:51 +0000
Message-ID: <401836.patch.c912397902c7@nixpkgs.nixlore.dev>
In-Reply-To: <401836@nixpkgs.nixlore.dev>
References: <401836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401836/commits/c912397902c748a8590d98242eb19daa2dd617f0
X-GitHub-Login: coastalwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grpc-stubs/default.nix     | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/grpc-stubs/default.nix

diff --git a/pkgs/development/python-modules/grpc-stubs/default.nix b/pkgs/development/python-modules/grpc-stubs/default.nix
new file mode 100644
index 000000000000..1893d6ebc303
--- /dev/null
+++ b/pkgs/development/python-modules/grpc-stubs/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  grpcio,
+  pythonOlder,
+  pytestCheckHook,
+  pytest-mypy-plugins,
+  types-protobuf,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "grpc-stubs";
+  version = "1.53.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "shabbyrobe";
+    repo = "grpc-stubs";
+    tag = version;
+    hash = "sha256-an7xztaCqxOEmf74Rgb8q9u/WsojFYkBiwtLRa1qqBQ=";
+  };
+
+  disabled = pythonOlder "3.6";
+
+  dependencies = [
+    types-protobuf
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    grpcio
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mypy-plugins
+  ];
+
+  meta = {
+    description = "gRPC typing stubs for Python";
+    homepage = "https://github.com/shabbyrobe/grpc-stubs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ coastalwhite ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54cd2320cbc1..62948abee4dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6007,6 +6007,8 @@ self: super: with self; {
 
   grpc-interceptor = callPackage ../development/python-modules/grpc-interceptor { };
 
+  grpc-stubs = callPackage ../development/python-modules/grpc-stubs { };
+
   grpcio = callPackage ../development/python-modules/grpcio { };
 
   grpcio-channelz = callPackage ../development/python-modules/grpcio-channelz { };
