From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mcp: init at 1.2.0
Date: Mon, 20 Jan 2025 19:38:59 +0000
Message-ID: <375369.patch.366eee3f1b63@nixpkgs.nixlore.dev>
In-Reply-To: <375369@nixpkgs.nixlore.dev>
References: <375369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375369/commits/366eee3f1b63d06bdbaad2d6d53a83e4df1bd379
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mcp/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcp/default.nix

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
new file mode 100644
index 000000000000..6055806fd7f1
--- /dev/null
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  hatchling,
+  anyio,
+  httpx-sse,
+  httpx,
+  pydantic-settings,
+  pydantic,
+  sse-starlette,
+  starlette,
+  uvicorn,
+}:
+
+buildPythonPackage rec {
+  pname = "mcp";
+  version = "1.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-KwbH7OmNbqnmN5yqONdLQyOFwzj7Uwy4Lixw6nrdlPU=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    anyio
+    httpx-sse
+    httpx
+    pydantic-settings
+    pydantic
+    sse-starlette
+    starlette
+    uvicorn
+  ];
+
+  pythonImportsCheck = [ "mcp" ];
+
+  meta = {
+    description = "Python implementation of the Model Context Protocol (MCP)";
+    homepage = "https://github.com/modelcontextprotocol/python-sdk";
+    changelog = "https://github.com/modelcontextprotocol/python-sdk/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gaelj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec3c6fc9c337..bb54243d60f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8028,6 +8028,8 @@ self: super: with self; {
 
   mcdreforged = callPackage ../development/python-modules/mcdreforged { };
 
+  mcp = callPackage ../development/python-modules/mcp { };
+
   mcstatus = callPackage ../development/python-modules/mcstatus { };
 
   mcuuid = callPackage ../development/python-modules/mcuuid { };
