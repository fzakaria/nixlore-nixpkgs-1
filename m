From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.peblar: init at 0.3.3
Date: Sun, 05 Jan 2025 19:32:15 +0000
Message-ID: <371229.patch.c4da49304055@nixpkgs.nixlore.dev>
In-Reply-To: <371229@nixpkgs.nixlore.dev>
References: <371229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371229/commits/c4da49304055b9270c682a2206e1557a8872f254
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python client for Peblar EV chargers

https://github.com/frenck/python-peblar
---
 .../python-modules/peblar/default.nix         | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/peblar/default.nix

diff --git a/pkgs/development/python-modules/peblar/default.nix b/pkgs/development/python-modules/peblar/default.nix
new file mode 100644
index 000000000000..4da178a76c50
--- /dev/null
+++ b/pkgs/development/python-modules/peblar/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  aiohttp,
+  aresponses,
+  awesomeversion,
+  backoff,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  mashumaro,
+  orjson,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
+  syrupy,
+  typer,
+  yarl,
+  zeroconf,
+}:
+
+buildPythonPackage rec {
+  pname = "peblar";
+  version = "0.3.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "frenck";
+    repo = "python-peblar";
+    tag = "v${version}";
+    hash = "sha256-Shusro3KspiMg44DaFW8sOoiRB0mvEZXh4x6/AmJXgQ=";
+  };
+
+  postPatch = ''
+    # Upstream doesn't set a version for GitHub releases
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${version}"'
+  '';
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    awesomeversion
+    backoff
+    mashumaro
+    orjson
+    yarl
+  ];
+
+  optional-dependencies = {
+    cli = [
+      typer
+      zeroconf
+    ];
+  };
+
+  nativeCheckInputs = [
+    aresponses
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "peblar" ];
+
+  meta = {
+    description = "Python client for Peblar EV chargers";
+    homepage = "https://github.com/frenck/python-peblar";
+    changelog = "https://github.com/frenck/python-peblar/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abac140b6209..d56548e0fa6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10132,6 +10132,8 @@ self: super: with self; {
 
   pebble = callPackage ../development/python-modules/pebble { };
 
+  peblar = callPackage ../development/python-modules/peblar { };
+
   pecan = callPackage ../development/python-modules/pecan { };
 
   peco = callPackage ../development/python-modules/peco { };
