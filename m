From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.presto-python-client: init at 0.8.4
Date: Wed, 02 Jul 2025 12:05:17 +0000
Message-ID: <421769.patch.80efdaba5b83@nixpkgs.nixlore.dev>
In-Reply-To: <421769@nixpkgs.nixlore.dev>
References: <421769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421769/commits/80efdaba5b835fc0693050a2318907dd2128895f
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../presto-python-client/default.nix          | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/presto-python-client/default.nix

diff --git a/pkgs/development/python-modules/presto-python-client/default.nix b/pkgs/development/python-modules/presto-python-client/default.nix
new file mode 100644
index 000000000000..1a02b277f178
--- /dev/null
+++ b/pkgs/development/python-modules/presto-python-client/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  click,
+  future,
+  httpretty,
+  pytestCheckHook,
+  requests,
+  requests-kerberos,
+  setuptools,
+  six,
+}:
+
+buildPythonPackage rec {
+  pname = "presto-python-client";
+  version = "0.8.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "prestodb";
+    repo = "presto-python-client";
+    tag = version;
+    hash = "sha256-ZpVcmX6jRu4PJ1RxtIR8i0EpfhhhP8HZVVkB7CWLrsM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+    future
+    requests
+    requests-kerberos
+    six
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    httpretty
+  ];
+
+  # Integration tests require network access
+  disabledTestPaths = [ "integration_tests" ];
+
+  pythonImportsCheck = [ "prestodb" ];
+
+  meta = {
+    description = "Client for Presto (https://prestodb.io), a distributed SQL engine for interactive and batch big data processing";
+    homepage = "https://github.com/prestodb/presto-python-client";
+    changelog = "https://github.com/prestodb/presto-python-client/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d3262b216a4..3b2dde700669 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11775,6 +11775,8 @@ self: super: with self; {
 
   preshed = callPackage ../development/python-modules/preshed { };
 
+  presto-python-client = callPackage ../development/python-modules/presto-python-client { };
+
   pretend = callPackage ../development/python-modules/pretend { };
 
   pretty-errors = callPackage ../development/python-modules/pretty-errors { };
