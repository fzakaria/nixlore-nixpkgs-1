From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.cloudcheck: init at 7.2.11
Date: Sat, 05 Jul 2025 07:08:21 +0000
Message-ID: <422629.patch.20ebd5f9bb5e@nixpkgs.nixlore.dev>
In-Reply-To: <422629@nixpkgs.nixlore.dev>
References: <422629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422629/commits/20ebd5f9bb5eee372bcbdaa894d6672859b42a0e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to check whether an IP address or hostname belongs to
popular cloud providers

https://github.com/blacklanternsecurity/cloudcheck
---
 pkgs/by-name/cl/cloudcheck/package.nix        |  1 +
 .../python-modules/cloudcheck/default.nix     | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloudcheck/package.nix
 create mode 100644 pkgs/development/python-modules/cloudcheck/default.nix

diff --git a/pkgs/by-name/cl/cloudcheck/package.nix b/pkgs/by-name/cl/cloudcheck/package.nix
new file mode 100644
index 000000000000..a53e1bc85b32
--- /dev/null
+++ b/pkgs/by-name/cl/cloudcheck/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication cloudcheck
diff --git a/pkgs/development/python-modules/cloudcheck/default.nix b/pkgs/development/python-modules/cloudcheck/default.nix
new file mode 100644
index 000000000000..9fc21ba22a5f
--- /dev/null
+++ b/pkgs/development/python-modules/cloudcheck/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  httpx,
+  poetry-core,
+  poetry-dynamic-versioning,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  radixtarget,
+  regex,
+}:
+
+buildPythonPackage rec {
+  pname = "cloudcheck";
+  version = "7.2.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "blacklanternsecurity";
+    repo = "cloudcheck";
+    tag = "v${version}";
+    hash = "sha256-z2KJ6EaqQLc2oQBZCfKMejPlTdgYGzmDPm/rGLHXCQA=";
+  };
+
+  pythonRelaxDeps = [ "radixtarget" ];
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = [
+    httpx
+    pydantic
+    radixtarget
+    regex
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "cloudcheck" ];
+
+  meta = {
+    description = "Module to check whether an IP address or hostname belongs to popular cloud providers";
+    homepage = "https://github.com/blacklanternsecurity/cloudcheck";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fe699918bd6..e556bafa00b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2626,6 +2626,8 @@ self: super: with self; {
 
   clldutils = callPackage ../development/python-modules/clldutils { };
 
+  cloudcheck = callPackage ../development/python-modules/cloudcheck { };
+
   cloudevents = callPackage ../development/python-modules/cloudevents { };
 
   cloudflare = callPackage ../development/python-modules/cloudflare { };
