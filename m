From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.aiosseclient: init at 0.1.3
Date: Wed, 12 Feb 2025 22:47:55 +0000
Message-ID: <381578.patch.be3896bb8be7@nixpkgs.nixlore.dev>
In-Reply-To: <381578@nixpkgs.nixlore.dev>
References: <381578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381578/commits/be3896bb8be75357d15d06aff312e00b232661eb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiosseclient/default.nix   | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiosseclient/default.nix

diff --git a/pkgs/development/python-modules/aiosseclient/default.nix b/pkgs/development/python-modules/aiosseclient/default.nix
new file mode 100644
index 000000000000..df2e9b33cb3f
--- /dev/null
+++ b/pkgs/development/python-modules/aiosseclient/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "aiosseclient";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ebraminio";
+    repo = "aiosseclient";
+    rev = version;
+    hash = "sha256-T97HmO53w1zNpASPU+LRcnqtnQVqPWtlOXycpBw4WmY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  doCheck = false; # requires network access
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aiosseclient" ];
+
+  meta = {
+    description = "Asynchronous Server Side Events (SSE) client for Python 3";
+    homepage = "https://github.com/ebraminio/aiosseclient/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 56129bd830c0..713e47d9ef90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -453,6 +453,8 @@ self: super: with self; {
 
   aiosqlite = callPackage ../development/python-modules/aiosqlite { };
 
+  aiosseclient = callPackage ../development/python-modules/aiosseclient { };
+
   aiosteamist = callPackage ../development/python-modules/aiosteamist { };
 
   aiostream = callPackage ../development/python-modules/aiostream { };
