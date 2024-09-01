From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/49] python312Packages.nice-go: init at 0.3.8
Date: Sun, 01 Sep 2024 02:36:55 +0000
Message-ID: <338722.patch.2f172d36569c@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722/commits/2f172d36569c5e9bec2e5fd89c30941b63b4494f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nice-go/default.nix        | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/nice-go/default.nix

diff --git a/pkgs/development/python-modules/nice-go/default.nix b/pkgs/development/python-modules/nice-go/default.nix
new file mode 100644
index 000000000000..9319ba10cda5
--- /dev/null
+++ b/pkgs/development/python-modules/nice-go/default.nix
@@ -0,0 +1,59 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  aiobotocore,
+  aiohttp,
+  lib,
+  poetry-core,
+  pycognito,
+  pytest-aiohttp,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  syrupy,
+  tenacity,
+  yarl,
+}:
+
+buildPythonPackage rec {
+  pname = "nice-go";
+  version = "0.3.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "IceBotYT";
+    repo = "nice-go";
+    rev = "refs/tags/${version}";
+    hash = "sha256-d035AA8N2yjkUJh2TBqkp2RLvH89cJXC4mFrny1sJ6k=";
+  };
+
+  build-system = [ poetry-core ];
+
+  pythonRelaxDeps = [ "tenacity" ];
+
+  dependencies = [
+    aiobotocore
+    aiohttp
+    pycognito
+    tenacity
+    yarl
+  ];
+
+  pythonImportsCheck = [ "nice_go" ];
+
+  nativeCheckInputs = [
+    pytest-aiohttp
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+    syrupy
+  ];
+
+  meta = {
+    changelog = "https://github.com/IceBotYT/nice-go/blob/${src.rev}/CHANGELOG.md";
+    description = "Control various Nice access control products";
+    homepage = "https://github.com/IceBotYT/nice-go";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a00c04f3afa4..e6acee719f11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8822,6 +8822,8 @@ self: super: with self; {
 
   nibe = callPackage ../development/python-modules/nibe { };
 
+  nice-go = callPackage ../development/python-modules/nice-go { };
+
   nidaqmx = callPackage ../development/python-modules/nidaqmx { };
 
   nikola = callPackage ../development/python-modules/nikola { };
