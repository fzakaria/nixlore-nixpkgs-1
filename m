From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.starlink-grpc-core: init at 1.2.3
Date: Sun, 06 Jul 2025 17:41:40 +0000
Message-ID: <422982.patch.3dc6001f94fc@nixpkgs.nixlore.dev>
In-Reply-To: <422982@nixpkgs.nixlore.dev>
References: <422982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422982/commits/3dc6001f94fc01250197f0b47b4b8dfe237bc99a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../starlink-grpc-core/default.nix            | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/starlink-grpc-core/default.nix

diff --git a/pkgs/development/python-modules/starlink-grpc-core/default.nix b/pkgs/development/python-modules/starlink-grpc-core/default.nix
new file mode 100644
index 000000000000..f84b01013280
--- /dev/null
+++ b/pkgs/development/python-modules/starlink-grpc-core/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  setuptools-scm,
+  grpcio,
+  protobuf,
+  yagrc,
+}:
+
+buildPythonPackage rec {
+  pname = "starlink-grpc-core";
+  version = "1.2.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "sparky8512";
+    repo = "starlink-grpc-tools";
+    tag = "v${version}";
+    hash = "sha256-TXj8cU5abVIA81vEylYgZCIAUk31BppwRdHMl9kOEPQ=";
+  };
+
+  pypaBuildFlags = [ "packaging" ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    grpcio
+    protobuf
+    yagrc
+  ];
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "starlink_grpc" ];
+
+  meta = {
+    description = "Core functions for Starlink gRPC communication";
+    homepage = "https://github.com/sparky8512/starlink-grpc-tools";
+    changelog = "https://github.com/sparky8512/starlink-grpc-tools/releases/tag/v${version}";
+    license = lib.licenses.unlicense;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b56d9758064c..c68453554d2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17116,6 +17116,8 @@ self: super: with self; {
 
   starline = callPackage ../development/python-modules/starline { };
 
+  starlink-grpc-core = callPackage ../development/python-modules/starlink-grpc-core { };
+
   stashy = callPackage ../development/python-modules/stashy { };
 
   static3 = callPackage ../development/python-modules/static3 { };
