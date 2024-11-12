From: "Xinglu Chen" <public@yoctocell.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.lark-oapi: init at 1.3.6
Date: Tue, 12 Nov 2024 09:13:16 +0000
Message-ID: <355381.patch.a7b3d5a43f2f@nixpkgs.nixlore.dev>
In-Reply-To: <355381@nixpkgs.nixlore.dev>
References: <355381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355381/commits/a7b3d5a43f2f0c332fe797f59778839b1af5806c
X-GitHub-Login: yoctocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lark-oapi/default.nix      | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/lark-oapi/default.nix

diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
new file mode 100644
index 000000000000..5f08797469ed
--- /dev/null
+++ b/pkgs/development/python-modules/lark-oapi/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  requests,
+  requests-toolbelt,
+  setuptools,
+  pycryptodome,
+  websockets,
+  protobuf3,
+  httpx,
+}:
+
+buildPythonPackage rec {
+  pname = "lark-oapi";
+  version = "1.3.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-jhis9H7z94KCJy2EM79Hy44ouDnmSIXirJ7fOCZA2G8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    requests
+    requests-toolbelt
+    pycryptodome
+    websockets
+    protobuf3
+    httpx
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "lark_oapi" ];
+
+  meta = {
+    homepage = "https://github.com/larksuite/oapi-sdk-python";
+    description = "Larksuite development interface SDK";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yoctocell ];
+  };
+}
