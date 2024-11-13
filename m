From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] python312Packages.rosdep: init at 0.25.1
Date: Wed, 13 Nov 2024 09:09:00 +0000
Message-ID: <355629.patch.63b225f1f801@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/63b225f1f8018ce75af6b823b761a0ae41633c1c
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rosdep/default.nix         | 70 +++++++++++++++++++
 .../python-modules/rosdistro/default.nix      |  5 +-
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 75 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/rosdep/default.nix

diff --git a/pkgs/development/python-modules/rosdep/default.nix b/pkgs/development/python-modules/rosdep/default.nix
new file mode 100644
index 000000000000..5472b3916f9f
--- /dev/null
+++ b/pkgs/development/python-modules/rosdep/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rosdep,
+  pyyaml,
+  setuptools,
+  catkin-pkg,
+  rospkg,
+  rosdistro,
+  pytestCheckHook,
+  nix-update-script,
+  testers,
+}:
+
+buildPythonPackage rec {
+  pname = "rosdep";
+  version = "0.25.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ros-infrastructure";
+    repo = "rosdep";
+    tag = version;
+    hash = "sha256-gubZKdB6OGECOJTR5HH3rX9D7egbvNchYgLcGcfh7tg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyyaml
+    catkin-pkg
+    rospkg
+    rosdistro
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  doCheck = false; # Disabled until I can get distutils to be found in checkPhase
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      helpTest = testers.runCommand {
+        name = "rosdep";
+        script = ''
+          rosdep --help
+          touch $out
+        '';
+        nativeBuildInputs = [ rosdep ];
+      };
+      versionTest = testers.testVersion {
+        package = rosdep;
+        command = "rosdep --version";
+        version = version;
+      };
+    };
+  };
+
+  meta = {
+    description = "Package manager abstraction tool for ROS";
+    homepage = "https://wiki.ros.org/rosdep";
+    mainProgram = "rosdep";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/rosdistro/default.nix b/pkgs/development/python-modules/rosdistro/default.nix
index f84c39b970b1..0a74775dc27b 100644
--- a/pkgs/development/python-modules/rosdistro/default.nix
+++ b/pkgs/development/python-modules/rosdistro/default.nix
@@ -33,10 +33,11 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    pytestCheckHook
+    # Disabled until I can get distutils to be found in checkPhase
+    # pytestCheckHook
   ];
 
-  doCheck = false; # Disabled until I can get distutils to be found in checkPhase
+  pythonImportCheck = [ "rosdistro" ];
 
   passthru = {
     updateScript = nix-update-script { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7f28b08d09b3..9760d2cf2084 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14304,6 +14304,8 @@ self: super: with self; {
 
   ropper = callPackage ../development/python-modules/ropper { };
 
+  rosdep = callPackage ../development/python-modules/rosdep { };
+
   rosdistro = callPackage ../development/python-modules/rosdistro { };
 
   rospkg = callPackage ../development/python-modules/rospkg { };
