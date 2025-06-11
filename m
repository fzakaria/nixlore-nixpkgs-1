From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/53] python3Packages.pysmarlaapi: init at 0.8.2
Date: Wed, 11 Jun 2025 19:39:39 +0000
Message-ID: <415930.patch.22baf4d2c5e0@nixpkgs.nixlore.dev>
In-Reply-To: <415930@nixpkgs.nixlore.dev>
References: <415930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415930/commits/22baf4d2c5e01a870b84a30ae6c4c7def699fb1c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysmarlaapi/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysmarlaapi/default.nix

diff --git a/pkgs/development/python-modules/pysmarlaapi/default.nix b/pkgs/development/python-modules/pysmarlaapi/default.nix
new file mode 100644
index 000000000000..560c0bccdac4
--- /dev/null
+++ b/pkgs/development/python-modules/pysmarlaapi/default.nix
@@ -0,0 +1,42 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  jsonpickle,
+  lib,
+  pysignalr,
+}:
+
+buildPythonPackage rec {
+  pname = "pysmarlaapi";
+  version = "0.8.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Explicatis-GmbH";
+    repo = "pysmarlaapi";
+    tag = version;
+    hash = "sha256-R+LoMXd+8I16ARgEz5us6VSRa64Ov4VKZ4KysTApk7c=";
+  };
+
+  build-system = [ flit-core ];
+
+  pythonRelaxDeps = true;
+
+  dependencies = [
+    aiohttp
+    jsonpickle
+    pysignalr
+  ];
+
+  pythonImportsCheck = [ "pysmarlaapi" ];
+
+  meta = {
+    changelog = "https://github.com/Explicatis-GmbH/pysmarlaapi/releases/tag/${src.tag}";
+    description = "Swing2Sleep Smarla API";
+    homepage = "https://github.com/Explicatis-GmbH/pysmarlaapi";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8291d2b76d67..e6f91e2c07aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13662,6 +13662,8 @@ self: super: with self; {
 
   pysmappee = callPackage ../development/python-modules/pysmappee { };
 
+  pysmarlaapi = callPackage ../development/python-modules/pysmarlaapi { };
+
   pysmart = callPackage ../development/python-modules/pysmart { };
 
   pysmartapp = callPackage ../development/python-modules/pysmartapp { };
