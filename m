From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.e2b: init at 1.5.1
Date: Sat, 14 Jun 2025 19:07:59 +0000
Message-ID: <416767.patch.607679339531@nixpkgs.nixlore.dev>
In-Reply-To: <416767@nixpkgs.nixlore.dev>
References: <416767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416767/commits/6076793395312e8e8f8b6018a9bfac52a9ffd4a4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/e2b/default.nix            | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/e2b/default.nix

diff --git a/pkgs/development/python-modules/e2b/default.nix b/pkgs/development/python-modules/e2b/default.nix
new file mode 100644
index 000000000000..b69af4f5ca00
--- /dev/null
+++ b/pkgs/development/python-modules/e2b/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  attrs,
+  httpcore,
+  httpx,
+  packaging,
+  protobuf,
+  python-dateutil,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "e2b";
+  version = "1.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "e2b-dev";
+    repo = "E2B";
+    tag = "@e2b/python-sdk@${version}";
+    hash = "sha256-6THRc4rv/mzOWbsN1FpUu56kjvHvVBssK2glNoGdSzI=";
+  };
+
+  sourceRoot = "${src.name}/packages/python-sdk";
+
+  build-system = [
+    poetry-core
+  ];
+
+  pythonRelaxDeps = [
+    "protobuf"
+  ];
+
+  dependencies = [
+    attrs
+    httpcore
+    httpx
+    packaging
+    protobuf
+    python-dateutil
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "e2b" ];
+
+  # Tests require an API key
+  # e2b.exceptions.AuthenticationException: API key is required, please visit the Team tab at https://e2b.dev/dashboard to get your API key.
+  doCheck = false;
+
+  meta = {
+    description = "E2B SDK that give agents cloud environments";
+    homepage = "https://github.com/e2b-dev/E2B/blob/main/packages/python-sdk";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9989d94c6afa..62f3e05007a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4379,6 +4379,8 @@ self: super: with self; {
 
   dynd = callPackage ../development/python-modules/dynd { };
 
+  e2b = callPackage ../development/python-modules/e2b { };
+
   e3-core = callPackage ../development/python-modules/e3-core { };
 
   e3-testsuite = callPackage ../development/python-modules/e3-testsuite { };
