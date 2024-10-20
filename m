From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python31{1,2}Packages.bokeh-sampledata: init at 2024.2
Date: Sun, 20 Oct 2024 21:11:13 +0000
Message-ID: <350096.patch.72ddbd5caeb2@nixpkgs.nixlore.dev>
In-Reply-To: <350096@nixpkgs.nixlore.dev>
References: <350096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350096/commits/72ddbd5caeb228e53a7c0018aee828c594139f60
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bokeh-sampledata/default.nix              | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/bokeh-sampledata/default.nix

diff --git a/pkgs/development/python-modules/bokeh-sampledata/default.nix b/pkgs/development/python-modules/bokeh-sampledata/default.nix
new file mode 100644
index 000000000000..e4bba2b69f1c
--- /dev/null
+++ b/pkgs/development/python-modules/bokeh-sampledata/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+  setuptools-git-versioning,
+
+  # dependencies
+  icalendar,
+  pandas,
+}:
+
+buildPythonPackage rec {
+  pname = "bokeh-sampledata";
+  version = "2024.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "bokeh_sampledata";
+    inherit version;
+    hash = "sha256-5j2qluedVj7IuE8gZy/+lPkFshRV+rjYPuM05G2jNiQ=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-git-versioning
+  ];
+
+  dependencies = [
+    icalendar
+    pandas
+  ];
+
+  pythonImportsCheck = [
+    "bokeh_sampledata"
+  ];
+
+  meta = {
+    description = "Sample datasets for Bokeh examples";
+    homepage = "https://pypi.org/project/bokeh-sampledata";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b4ce7eebdcc..bda968196ccd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1753,6 +1753,8 @@ self: super: with self; {
 
   bokeh = callPackage ../development/python-modules/bokeh { };
 
+  bokeh-sampledata = callPackage ../development/python-modules/bokeh-sampledata { };
+
   boltons = callPackage ../development/python-modules/boltons { };
 
   boltztrap2 = callPackage ../development/python-modules/boltztrap2 { };
