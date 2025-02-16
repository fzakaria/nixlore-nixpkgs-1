From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.browserforge: init at 1.1.0
Date: Sun, 16 Feb 2025 07:38:56 +0000
Message-ID: <382506.patch.d82f85b92605@nixpkgs.nixlore.dev>
In-Reply-To: <382506@nixpkgs.nixlore.dev>
References: <382506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382506/commits/d82f85b92605f7ff85ef88c5c7ee907757a55907
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intelligent browser header & fingerprint generator

https://github.com/daijro/browserforge
---
 .../python-modules/browserforge/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/browserforge/default.nix

diff --git a/pkgs/development/python-modules/browserforge/default.nix b/pkgs/development/python-modules/browserforge/default.nix
new file mode 100644
index 000000000000..a9c9b50ac338
--- /dev/null
+++ b/pkgs/development/python-modules/browserforge/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  aiofiles,
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  httpx,
+  orjson,
+  poetry-core,
+  pythonOlder,
+  rich,
+}:
+
+buildPythonPackage rec {
+  pname = "browserforge";
+  version = "1.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "daijro";
+    repo = "browserforge";
+    tag = "v${version}";
+    hash = "sha256-+uBKVugPScr0gggYaxAdelLKKrmXGY6rWTwhFqBMTcA=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiofiles
+    click
+    httpx
+    orjson
+    rich
+  ];
+
+  # Module has no test
+  doCheck = false;
+
+  pythonImportsCheck = [ "browserforge" ];
+
+  meta = {
+    description = "Intelligent browser header & fingerprint generator";
+    homepage = "https://github.com/daijro/browserforge";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34c3ba4022d3..65303f03893b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1938,6 +1938,8 @@ self: super: with self; {
 
   browser-cookie3 = callPackage ../development/python-modules/browser-cookie3 { };
 
+  browserforge = callPackage ../development/python-modules/browserforge { };
+
   brunt = callPackage ../development/python-modules/brunt { };
 
   bsddb3 = callPackage ../development/python-modules/bsddb3 { };
