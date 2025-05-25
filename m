From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mcpo: init at 0.0.14
Date: Sun, 25 May 2025 16:13:08 +0000
Message-ID: <410836.patch.9146fd1ca536@nixpkgs.nixlore.dev>
In-Reply-To: <410836@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836/commits/9146fd1ca5364944b026210f97e9773a27ea7fbb
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcpo/package.nix              |  4 ++
 .../python-modules/mcpo/default.nix           | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcpo/package.nix
 create mode 100644 pkgs/development/python-modules/mcpo/default.nix

diff --git a/pkgs/by-name/mc/mcpo/package.nix b/pkgs/by-name/mc/mcpo/package.nix
new file mode 100644
index 000000000000..69daad9fdfae
--- /dev/null
+++ b/pkgs/by-name/mc/mcpo/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication mcpo
diff --git a/pkgs/development/python-modules/mcpo/default.nix b/pkgs/development/python-modules/mcpo/default.nix
new file mode 100644
index 000000000000..65abc7195df1
--- /dev/null
+++ b/pkgs/development/python-modules/mcpo/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build system
+  hatchling,
+
+  # dependencies
+  click,
+  fastapi,
+  mcp,
+  passlib,
+  pydantic,
+  pydantic-core,
+  pydantic-settings,
+  pyjwt,
+  pytestCheckHook,
+  python-dotenv,
+  pythonOlder,
+  typer,
+  uvicorn,
+}:
+
+buildPythonPackage rec {
+  pname = "mcpo";
+  version = "0.0.14";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "open-webui";
+    repo = "mcpo";
+    tag = "v${version}";
+    hash = "sha256-viwf0wjNvp/MyJHHYrWOqQe/bUJp6y7Yu9uVan7gC/U=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    click
+    fastapi
+    mcp
+    passlib
+    pydantic
+    pydantic-core
+    pydantic-settings
+    pyjwt
+    python-dotenv
+    typer
+    uvicorn
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "mcpo" ];
+
+  meta = {
+    description = "Simple, secure MCP-to-OpenAPI proxy server";
+    homepage = "https://github.com/open-webui/mcpo/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ codgician ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4bbc973724f6..4015d00f96fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9303,6 +9303,8 @@ self: super: with self; {
 
   mcpadapt = callPackage ../development/python-modules/mcpadapt { };
 
+  mcpo = callPackage ../development/python-modules/mcpo { };
+
   mcstatus = callPackage ../development/python-modules/mcstatus { };
 
   mcuuid = callPackage ../development/python-modules/mcuuid { };
