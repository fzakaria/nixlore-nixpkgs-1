From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] python312Packages.zha-quirks: fix test with zigpy 0.65.3
Date: Sat, 10 Aug 2024 18:21:45 +0000
Message-ID: <333745.patch.247b77874e27@nixpkgs.nixlore.dev>
In-Reply-To: <333745@nixpkgs.nixlore.dev>
References: <333745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333745/commits/247b77874e27c111befb98111ffc7f41b87a9730
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zha-quirks/default.nix            |  5 +++++
 .../zha-quirks/zigpy-0.65.3-compat.patch             | 12 ++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/zha-quirks/zigpy-0.65.3-compat.patch

diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
index 6d96954257ce..17d50b428b7a 100644
--- a/pkgs/development/python-modules/zha-quirks/default.nix
+++ b/pkgs/development/python-modules/zha-quirks/default.nix
@@ -24,6 +24,11 @@ buildPythonPackage rec {
     hash = "sha256-LudwIENP1KCX7+HwyklCUdAu5mRLDcnMEZBzbRH2FM0=";
   };
 
+  patches = [
+    # https://github.com/zigpy/zha-device-handlers/pull/3296
+    ./zigpy-0.65.3-compat.patch
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail ', "setuptools-git-versioning<2"' "" \
diff --git a/pkgs/development/python-modules/zha-quirks/zigpy-0.65.3-compat.patch b/pkgs/development/python-modules/zha-quirks/zigpy-0.65.3-compat.patch
new file mode 100644
index 000000000000..0c1f573ae433
--- /dev/null
+++ b/pkgs/development/python-modules/zha-quirks/zigpy-0.65.3-compat.patch
@@ -0,0 +1,12 @@
+diff --git a/tests/conftest.py b/tests/conftest.py
+index e64beb2..c1f0785 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -88,7 +88,6 @@ class MockApp(zigpy.application.ControllerApplication):
+ def app_controller_mock():
+     """App controller mock."""
+     config = {"device": {"path": "/dev/ttyUSB0"}, "database": None}
+-    config = MockApp.SCHEMA(config)
+     app = MockApp(config)
+     return app
+ 
