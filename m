From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] python312Packages.bloom: init at 0.12.0
Date: Wed, 13 Nov 2024 09:09:01 +0000
Message-ID: <355629.patch.453d68fc11a3@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/453d68fc11a388dd9e652ad24c6ce33eeeb694b9
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bloom/default.nix          | 80 +++++++++++++++++++
 .../python-modules/bloom/empy-v4.patch        | 13 +++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 95 insertions(+)
 create mode 100644 pkgs/development/python-modules/bloom/default.nix
 create mode 100644 pkgs/development/python-modules/bloom/empy-v4.patch

diff --git a/pkgs/development/python-modules/bloom/default.nix b/pkgs/development/python-modules/bloom/default.nix
new file mode 100644
index 000000000000..6382f8246a20
--- /dev/null
+++ b/pkgs/development/python-modules/bloom/default.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  bloom,
+  catkin-pkg,
+  empy,
+  rosdep,
+  rosdistro,
+  setuptools,
+  vcstools,
+  pytestCheckHook,
+  nix-update-script,
+  testers,
+}:
+
+buildPythonPackage rec {
+  pname = "bloom";
+  version = "0.12.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ros-infrastructure";
+    repo = "bloom";
+    rev = version;
+    hash = "sha256-kTep9kjS1xNyTfuKEtMts2pVGMOXzUqDyMUwEpcbRXo=";
+  };
+
+  patches = [
+    # TODO: Finish
+    ./empy-v4.patch
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    catkin-pkg
+    empy
+    rosdep
+    rosdistro
+    vcstools # Note: vcstools is abandoned. Once bloom is updated to remove this dependency, it should be removed from nixpkgs.
+  ];
+
+  nativeCheckInputs = [
+    # I'm having trouble with pytest not finding rosdistro (?!)
+    # pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "bloom" ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      helpTest = testers.runCommand {
+        name = "bloom";
+        script = ''
+          bloom-release --help
+          touch $out
+        '';
+        nativeBuildInputs = [ rosdep ];
+      };
+      versionTest = testers.testVersion {
+        package = bloom;
+        command = "bloom-release --version";
+        version = version;
+      };
+    };
+  };
+
+  meta = {
+    description = "A release automation tool which makes releasing catkin (http://ros.org/wiki/catkin) packages easier";
+    homepage = "https://github.com/ros-infrastructure/bloom";
+    changelog = "https://github.com/ros-infrastructure/bloom/blob/master/CHANGELOG.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      nim65s
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/bloom/empy-v4.patch b/pkgs/development/python-modules/bloom/empy-v4.patch
new file mode 100644
index 000000000000..2c8cde2bd02f
--- /dev/null
+++ b/pkgs/development/python-modules/bloom/empy-v4.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index 32607e9..1bf7c76 100755
+--- a/setup.py
++++ b/setup.py
+@@ -20,7 +20,7 @@ setup(
+     install_requires=[
+         'catkin_pkg >= 0.4.3',
+         'setuptools',
+-        'empy < 4',
++        'empy',
+         'packaging',
+         'python-dateutil',
+         'PyYAML',
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9760d2cf2084..079fd6114222 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1779,6 +1779,8 @@ self: super: with self; {
 
   bloodyad = callPackage ../development/python-modules/bloodyad { };
 
+  bloom = callPackage ../development/python-modules/bloom { };
+
   blosc2 = callPackage ../development/python-modules/blosc2 { };
 
   bluecurrent-api = callPackage ../development/python-modules/bluecurrent-api { };
