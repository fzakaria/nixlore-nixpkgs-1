From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyopensprinkler: init at 0.7.15
Date: Thu, 10 Jul 2025 07:31:13 +0000
Message-ID: <423969.patch.8db8449ac825@nixpkgs.nixlore.dev>
In-Reply-To: <423969@nixpkgs.nixlore.dev>
References: <423969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423969/commits/8db8449ac82515930decad934c4f5eac2c2904cd
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyopensprinkler/default.nix               | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyopensprinkler/default.nix

diff --git a/pkgs/development/python-modules/pyopensprinkler/default.nix b/pkgs/development/python-modules/pyopensprinkler/default.nix
new file mode 100644
index 000000000000..b95ae440bd14
--- /dev/null
+++ b/pkgs/development/python-modules/pyopensprinkler/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  backoff,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "pyopensprinkler";
+  version = "0.7.15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vinteo";
+    repo = "py-opensprinkler";
+    rev = version;
+    hash = "sha256-OfC3YYP2GeoiJh+3Ti35dmjtjg4xpN7KXPy/5BA3pPs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    backoff
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [ "pyopensprinkler" ];
+
+  meta = {
+    changelog = "https://github.com/vinteo/py-opensprinkler/releases/tag/${version}";
+    homepage = "https://github.com/vinteo/py-opensprinkler";
+    maintainers = with lib.maintainers; [ jfly ];
+    license = lib.licenses.mit;
+    description = "Python module for OpenSprinker API";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 111031fcc16c..6eeb0d576886 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13340,6 +13340,8 @@ self: super: with self; {
 
   pyopengltk = callPackage ../development/python-modules/pyopengltk { };
 
+  pyopensprinkler = callPackage ../development/python-modules/pyopensprinkler { };
+
   pyopenssl = callPackage ../development/python-modules/pyopenssl { };
 
   pyopenuv = callPackage ../development/python-modules/pyopenuv { };
