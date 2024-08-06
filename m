From: "Geraldo Nascimento" <geraldogabriel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] onecache: init at 0.7.0
Date: Tue, 06 Aug 2024 19:43:16 +0000
Message-ID: <332808.patch.5f3431731ac8@nixpkgs.nixlore.dev>
In-Reply-To: <332808@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808/commits/5f3431731ac8ced81c9e2f7203f04536c2d5db8e
X-GitHub-Login: geraldog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Florian <florian.brandes@posteo.de>
---
 .../python-modules/onecache/default.nix       | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/onecache/default.nix

diff --git a/pkgs/development/python-modules/onecache/default.nix b/pkgs/development/python-modules/onecache/default.nix
new file mode 100644
index 000000000000..03a8520bbfe0
--- /dev/null
+++ b/pkgs/development/python-modules/onecache/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  poetry-core,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-asyncio,
+  stdenv,
+}:
+
+buildPythonPackage rec {
+  pname = "onecache";
+  version = "0.7.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "sonic182";
+    repo = "onecache";
+    rev = "refs/tags/${version}";
+    hash = "sha256-go/3HntSLzzTmHS9CxGPHT6mwXl+6LuWFmkGygGIjqU=";
+  };
+
+  build-system = [ poetry-core ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-asyncio
+  ];
+
+  disabledTests = lib.optionals stdenv.isDarwin [
+    # test fails due to unknown reason on darwin
+    "test_lru_and_ttl_refresh"
+  ];
+
+  pythonImportsCheck = [ "onecache" ];
+
+  meta = {
+    changelog = "https://github.com/sonic182/onecache/blob/${version}/CHANGELOG.md";
+    description = "Python LRU and TTL cache for sync and async code";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/sonic182/onecache";
+    maintainers = with lib.maintainers; [ geraldog ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8544f7c7d8f1..65716fa2895c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9373,6 +9373,8 @@ self: super: with self; {
 
   ondilo = callPackage ../development/python-modules/ondilo { };
 
+  onecache = callPackage ../development/python-modules/onecache { };
+
   onetimepass = callPackage ../development/python-modules/onetimepass { };
 
   onigurumacffi = callPackage ../development/python-modules/onigurumacffi { };
