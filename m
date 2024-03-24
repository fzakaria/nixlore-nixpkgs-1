From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.mozart-api: init at 3.4.1.8.2
Date: Sun, 24 Mar 2024 21:33:18 +0000
Message-ID: <298744.patch.b952c2221f1a@nixpkgs.nixlore.dev>
In-Reply-To: <298744@nixpkgs.nixlore.dev>
References: <298744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298744/commits/b952c2221f1af740f48a73ecb1b4609196b0d9ca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for the Mozart platform API

https://pypi.org/project/mozart-api
---
 .../python-modules/mozart-api/default.nix     | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/mozart-api/default.nix

diff --git a/pkgs/development/python-modules/mozart-api/default.nix b/pkgs/development/python-modules/mozart-api/default.nix
new file mode 100644
index 000000000000..bbebd07cc4c2
--- /dev/null
+++ b/pkgs/development/python-modules/mozart-api/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, aenum
+, aioconsole
+, aiohttp
+, aiohttp-retry
+, buildPythonPackage
+, fetchPypi
+, inflection
+, poetry-core
+, pydantic
+, python-dateutil
+, pythonOlder
+, typing-extensions
+, urllib3
+, pythonRelaxDepsHook
+, websockets
+, zeroconf
+}:
+
+buildPythonPackage rec {
+  pname = "mozart-api";
+  version = "3.4.1.8.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    pname = "mozart_api";
+    inherit version;
+    hash = "sha256-SxKJ+w99rybxutd35JYKJCSo5fTPuwGrAmBggD9Ud4M=";
+  };
+
+  pythonRelaxDeps = [
+    "pydantic"
+  ];
+
+  build-system = [
+    poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  dependencies = [
+    aenum
+    aioconsole
+    aiohttp
+    aiohttp-retry
+    inflection
+    pydantic
+    python-dateutil
+    typing-extensions
+    urllib3
+    websockets
+    zeroconf
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mozart_api"
+  ];
+
+  meta = with lib; {
+    description = "Module for the Mozart platform API";
+    homepage = "https://pypi.org/project/mozart-api";
+    changelog = "https://github.com/bang-olufsen/mozart-open-api/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e2d071a8ec7b..7a9bcc88fbea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7513,6 +7513,8 @@ self: super: with self; {
 
   mox3 = callPackage ../development/python-modules/mox3 { };
 
+  mozart-api = callPackage ../development/python-modules/mozart-api { };
+
   mpd2 = callPackage ../development/python-modules/mpd2 { };
 
   mpi4py = callPackage ../development/python-modules/mpi4py { };
