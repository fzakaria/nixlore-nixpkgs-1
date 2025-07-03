From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/45] python3Packages.altruistclient: init at 0.1.1
Date: Thu, 03 Jul 2025 17:46:31 +0000
Message-ID: <422162.patch.723f6f0e4ed8@nixpkgs.nixlore.dev>
In-Reply-To: <422162@nixpkgs.nixlore.dev>
References: <422162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422162/commits/723f6f0e4ed8af478db6c1f42cc14f0efe3f773c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/altruistclient/default.nix | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/altruistclient/default.nix

diff --git a/pkgs/development/python-modules/altruistclient/default.nix b/pkgs/development/python-modules/altruistclient/default.nix
new file mode 100644
index 000000000000..e3f748c834ea
--- /dev/null
+++ b/pkgs/development/python-modules/altruistclient/default.nix
@@ -0,0 +1,47 @@
+{
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  poetry-core,
+  pytest-asyncio,
+  pytestCheckHook,
+  zeroconf,
+}:
+
+buildPythonPackage rec {
+  pname = "altruistclient";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LoSk-p";
+    repo = "altruistclient";
+    tag = version;
+    hash = "sha256-36qqB9e53eZgMgwXzrXlMOySnuqmT3vLiU02NL9xtko=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiohttp
+    zeroconf
+  ];
+
+  pythonImportsCheck = [ "altruistclient" ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/LoSk-p/altruistclient/releases/tag/${src.tag}";
+    description = "Async library for discovering and fetching data from Altruist sensors";
+    homepage = "https://github.com/LoSk-p/altruistclient";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bdc549cf469f..adaaa4d83419 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -627,6 +627,8 @@ self: super: with self; {
 
   altgraph = callPackage ../development/python-modules/altgraph { };
 
+  altruistclient = callPackage ../development/python-modules/altruistclient { };
+
   amaranth = callPackage ../development/python-modules/amaranth { };
 
   amaranth-boards = callPackage ../development/python-modules/amaranth-boards { };
