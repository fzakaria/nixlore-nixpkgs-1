From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.volkswagencarnet: init at 5.0.2
Date: Mon, 22 Jul 2024 10:07:25 +0000
Message-ID: <329118.patch.1cedd70d3c68@nixpkgs.nixlore.dev>
In-Reply-To: <329118@nixpkgs.nixlore.dev>
References: <329118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329118/commits/1cedd70d3c682831956435700c98b5bdf4dac577
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../volkswagencarnet/default.nix              | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/volkswagencarnet/default.nix

diff --git a/pkgs/development/python-modules/volkswagencarnet/default.nix b/pkgs/development/python-modules/volkswagencarnet/default.nix
new file mode 100644
index 000000000000..9335402ea3f9
--- /dev/null
+++ b/pkgs/development/python-modules/volkswagencarnet/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  aiohttp,
+  beautifulsoup4,
+  lxml,
+  pyjwt,
+  freezegun,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "volkswagencarnet";
+  version = "5.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "robinostlund";
+    repo = "volkswagencarnet";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-NpfkhFGxd3VjLjQ8pPpamYgwc5zqWt5CojONe4L1s4s=";
+  };
+
+  postPatch = ''
+    substituteInPlace tests/conftest.py \
+      --replace-fail 'pytest_plugins = ["pytest_cov"]' 'pytest_plugins = []'
+  '';
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    aiohttp
+    beautifulsoup4
+    lxml
+    pyjwt
+  ];
+
+  pythonImportsCheck = [ "volkswagencarnet" ];
+
+  nativeCheckInputs = [
+    freezegun
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "A python library for volkswagen carnet";
+    homepage = "https://github.com/robinostlund/volkswagencarnet";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5ce6f7083e3..4ee951cfc789 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17040,6 +17040,8 @@ self: super: with self; {
 
   volatile = callPackage ../development/python-modules/volatile { };
 
+  volkswagencarnet = callPackage ../development/python-modules/volkswagencarnet { };
+
   volkszaehler = callPackage ../development/python-modules/volkszaehler { };
 
   voluptuous = callPackage ../development/python-modules/voluptuous { };
