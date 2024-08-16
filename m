From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] python312Packages.zha-quirks: 0.0.118 -> 0.0.119
Date: Fri, 16 Aug 2024 21:57:55 +0000
Message-ID: <335249.patch.1a7ba9a79835@nixpkgs.nixlore.dev>
In-Reply-To: <335249@nixpkgs.nixlore.dev>
References: <335249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335249/commits/1a7ba9a7983584255a301519750f8b44bca216a1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zigpy/zha-device-handlers/releases/tag/0.0.119
---
 .../python-modules/zha-quirks/default.nix            |  9 ++-------
 .../zha-quirks/zigpy-0.65.3-compat.patch             | 12 ------------
 2 files changed, 2 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/development/python-modules/zha-quirks/zigpy-0.65.3-compat.patch

diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
index 17d50b428b7a..d3be6151e7fb 100644
--- a/pkgs/development/python-modules/zha-quirks/default.nix
+++ b/pkgs/development/python-modules/zha-quirks/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "zha-quirks";
-  version = "0.0.118";
+  version = "0.0.119";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -21,14 +21,9 @@ buildPythonPackage rec {
     owner = "zigpy";
     repo = "zha-device-handlers";
     rev = "refs/tags/${version}";
-    hash = "sha256-LudwIENP1KCX7+HwyklCUdAu5mRLDcnMEZBzbRH2FM0=";
+    hash = "sha256-QvytImEpDk+3IeWVh9bYaX60u+mx4SVXuRxAd/YjPTE=";
   };
 
-  patches = [
-    # https://github.com/zigpy/zha-device-handlers/pull/3296
-    ./zigpy-0.65.3-compat.patch
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail ', "setuptools-git-versioning<2"' "" \
diff --git a/pkgs/development/python-modules/zha-quirks/zigpy-0.65.3-compat.patch b/pkgs/development/python-modules/zha-quirks/zigpy-0.65.3-compat.patch
deleted file mode 100644
index 0c1f573ae433..000000000000
--- a/pkgs/development/python-modules/zha-quirks/zigpy-0.65.3-compat.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/tests/conftest.py b/tests/conftest.py
-index e64beb2..c1f0785 100644
---- a/tests/conftest.py
-+++ b/tests/conftest.py
-@@ -88,7 +88,6 @@ class MockApp(zigpy.application.ControllerApplication):
- def app_controller_mock():
-     """App controller mock."""
-     config = {"device": {"path": "/dev/ttyUSB0"}, "database": None}
--    config = MockApp.SCHEMA(config)
-     app = MockApp(config)
-     return app
- 
