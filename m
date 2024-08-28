From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.python-socketio-v4: init at 4.6.1
Date: Wed, 28 Aug 2024 16:00:09 +0000
Message-ID: <337965.patch.d56a9accad4e@nixpkgs.nixlore.dev>
In-Reply-To: <337965@nixpkgs.nixlore.dev>
References: <337965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337965/commits/d56a9accad4ef794279d0d7f617e58849ddd3130
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-socketio-v4/default.nix            | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-socketio-v4/default.nix

diff --git a/pkgs/development/python-modules/python-socketio-v4/default.nix b/pkgs/development/python-modules/python-socketio-v4/default.nix
new file mode 100644
index 000000000000..3f2e17685581
--- /dev/null
+++ b/pkgs/development/python-modules/python-socketio-v4/default.nix
@@ -0,0 +1,54 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  python-engineio-v3,
+  requests,
+  setuptools,
+  six,
+  websocket-client,
+  websockets,
+}:
+
+buildPythonPackage rec {
+  pname = "python-socketio-v4";
+  version = "4.6.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-3VzLPYT4p4Uh2U4DMpxu6kq1NPZXlOqWOljLOe0bM40=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    python-engineio-v3
+    six
+  ];
+
+  optional-dependencies = {
+    client = [
+      requests
+      websocket-client
+    ];
+    asyncio_client = [
+      aiohttp
+      websockets
+    ];
+  };
+
+  pythonImportsCheck = [ "socketio_v4" ];
+
+  # no tests on PyPI
+  doCheck = false;
+
+  meta = {
+    description = "Socket.IO server";
+    homepage = "https://github.com/bdraco/python-socketio-v4";
+    license = lib.licenses.mit;
+    longDescription = "This is a release of 4.6.1 under the “socketio_v4” namespace for old systems.";
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1fe9b334f571..0afe30a34bbd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13088,6 +13088,8 @@ self: super: with self; {
 
   python-socketio = callPackage ../development/python-modules/python-socketio { };
 
+  python-socketio-v4 = callPackage ../development/python-modules/python-socketio-v4 { };
+
   python-socks = callPackage ../development/python-modules/python-socks { };
 
   python-sql = callPackage ../development/python-modules/python-sql { };
