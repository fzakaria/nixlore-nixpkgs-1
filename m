From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/49] python312Packages.aiohttp-sse-client2: init at 0.3.0
Date: Sun, 01 Sep 2024 02:36:52 +0000
Message-ID: <338722.patch.50c9581c8bd7@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/50c9581c8bd7bf73359ed382ddf10f1bd5339ab9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aiohttp-sse-client2/default.nix           | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiohttp-sse-client2/default.nix

diff --git a/pkgs/development/python-modules/aiohttp-sse-client2/default.nix b/pkgs/development/python-modules/aiohttp-sse-client2/default.nix
new file mode 100644
index 000000000000..f4d3709a3d91
--- /dev/null
+++ b/pkgs/development/python-modules/aiohttp-sse-client2/default.nix
@@ -0,0 +1,57 @@
+{
+  aiohttp,
+  attrs,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  multidict,
+  pytest-aiohttp,
+  pytestCheckHook,
+  setuptools,
+  yarl,
+}:
+
+buildPythonPackage rec {
+  pname = "aiohttp-sse-client2";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "compat-fork";
+    repo = "aiohttp-sse-client";
+    rev = "refs/tags/${version}";
+    hash = "sha256-uF39gpOYzNotVVYQShUoiuvYAhSRex2T1NfuhgwSCR4=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "pytest-runner" ""
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    attrs
+    multidict
+    yarl
+  ];
+
+  pythonImportsCheck = [ "aiohttp_sse_client2" ];
+
+  nativeCheckInputs = [
+    pytest-aiohttp
+    pytestCheckHook
+  ];
+
+  # tests access the internet
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/compat-fork/aiohttp-sse-client/blob/${src.rev}/README.rst#fork-changelog";
+    description = "Server-Sent Event python client library based on aiohttp";
+    homepage = "https://github.com/compat-fork/aiohttp-sse-client";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2dad059a3965..644eb1b55ae6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -269,6 +269,8 @@ self: super: with self; {
 
   aiohttp-socks = callPackage ../development/python-modules/aiohttp-socks { };
 
+  aiohttp-sse-client2 = callPackage ../development/python-modules/aiohttp-sse-client2 { };
+
   aiohttp-swagger = callPackage ../development/python-modules/aiohttp-swagger { };
 
   aiohttp-wsgi = callPackage ../development/python-modules/aiohttp-wsgi { };
