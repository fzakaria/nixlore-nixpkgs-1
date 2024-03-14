From: "Auguste \"laggron42\" Charpentier" <laggron42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] aiohttp-json-rpc: init at 0.13.3
Date: Thu, 14 Mar 2024 19:42:04 +0000
Message-ID: <295960.patch.70091586945b@nixpkgs.nixlore.dev>
In-Reply-To: <295960@nixpkgs.nixlore.dev>
References: <295960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295960/commits/70091586945b32101187d205862ac8634c00dc64
X-GitHub-Login: laggron42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aiohttp-json-rpc/default.nix              | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiohttp-json-rpc/default.nix

diff --git a/pkgs/development/python-modules/aiohttp-json-rpc/default.nix b/pkgs/development/python-modules/aiohttp-json-rpc/default.nix
new file mode 100644
index 000000000000..e86a841f68f9
--- /dev/null
+++ b/pkgs/development/python-modules/aiohttp-json-rpc/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, wheel
+, aiohttp
+}:
+
+buildPythonPackage rec {
+  pname = "aiohttp-json-rpc";
+  version = "0.13.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-YjehBEeMIsbvlsciegHWgyWXtBTkt5pS2FWTNWoWnpk=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    aiohttp
+  ];
+
+  pythonImportsCheck = [ "aiohttp_json_rpc" ];
+
+  meta = with lib; {
+    description = "Implementation JSON-RPC 2.0 server and client using aiohttp on top of websockets transport";
+    homepage = "https://pypi.org/project/aiohttp-json-rpc/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ laggron42 ];
+  };
+}
