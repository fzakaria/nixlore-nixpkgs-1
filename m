From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.python-engineio-v3: init at 3.14.2
Date: Wed, 28 Aug 2024 16:00:08 +0000
Message-ID: <337965.patch.a05032dc520b@nixpkgs.nixlore.dev>
In-Reply-To: <337965@nixpkgs.nixlore.dev>
References: <337965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337965/commits/a05032dc520b02dfc344bdab8ca4f1ad354fb4b3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-engineio-v3/default.nix            | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-engineio-v3/default.nix

diff --git a/pkgs/development/python-modules/python-engineio-v3/default.nix b/pkgs/development/python-modules/python-engineio-v3/default.nix
new file mode 100644
index 000000000000..65d755b43551
--- /dev/null
+++ b/pkgs/development/python-modules/python-engineio-v3/default.nix
@@ -0,0 +1,46 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  requests,
+  setuptools,
+  six,
+  websocket-client,
+}:
+
+buildPythonPackage rec {
+  pname = "python-engineio-v3";
+  version = "3.14.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-tYri/+OKIJAWWzeijFwgY9PK66lH584dvZnoBWyzaFw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
+
+  optional-dependencies = {
+    client = [
+      requests
+      websocket-client
+    ];
+    asyncio_client = [ aiohttp ];
+  };
+
+  pythonImportsCheck = [ "engineio_v3" ];
+
+  # no tests on PyPI
+  doCheck = false;
+
+  meta = {
+    description = "Engine.IO server";
+    homepage = "https://github.com/bdraco/python-engineio-v3";
+    license = lib.licenses.mit;
+    longDescription = "This is a release of 3.14.2 under the “engineio_v3” namespace for old systems.";
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9320c4ec1ff9..1fe9b334f571 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12890,6 +12890,8 @@ self: super: with self; {
 
   python-engineio = callPackage ../development/python-modules/python-engineio { };
 
+  python-engineio-v3 = callPackage ../development/python-modules/python-engineio-v3 { };
+
   python-etcd = callPackage ../development/python-modules/python-etcd { };
 
   python-ev3dev2 = callPackage ../development/python-modules/python-ev3dev2 { };
