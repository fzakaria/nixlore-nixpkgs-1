From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] python312Packages.asyncer: init at 0.0.8
Date: Fri, 28 Mar 2025 06:28:43 +0000
Message-ID: <393904.patch.2bcbd7d5a3dc@nixpkgs.nixlore.dev>
In-Reply-To: <393904@nixpkgs.nixlore.dev>
References: <393904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393904/commits/2bcbd7d5a3dc7db3e638aad00379b617b0f1dc89
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyncer/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/asyncer/default.nix

diff --git a/pkgs/development/python-modules/asyncer/default.nix b/pkgs/development/python-modules/asyncer/default.nix
new file mode 100644
index 000000000000..2d1e79dde057
--- /dev/null
+++ b/pkgs/development/python-modules/asyncer/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pdm-backend,
+  anyio,
+  typing-extensions,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "asyncer";
+  version = "0.0.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fastapi";
+    repo = "asyncer";
+    tag = version;
+    hash = "sha256-SbByOiTYzp+G+SvsDqXOQBAG6nigtBXiQmfGgfKRqvM=";
+  };
+
+  build-system = [ pdm-backend ];
+
+  dependencies = [
+    anyio
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "asyncer" ];
+
+  meta = {
+    description = "Asyncer, async and await, focused on developer experience";
+    homepage = "https://github.com/fastapi/asyncer";
+    changelog = "https://github.com/fastapi/asyncer/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 66883f7d525b..365e50bd44ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -994,6 +994,8 @@ self: super: with self; {
 
   asynccmd = callPackage ../development/python-modules/asynccmd { };
 
+  asyncer = callPackage ../development/python-modules/asyncer { };
+
   asyncinotify = callPackage ../development/python-modules/asyncinotify { };
 
   asyncio-dgram = callPackage ../development/python-modules/asyncio-dgram { };
