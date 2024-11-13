From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] python312Packages.rospkg: init at 1.5.1
Date: Wed, 13 Nov 2024 09:08:58 +0000
Message-ID: <355629.patch.b82f764692d4@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/b82f764692d48f31260da2bc09d67ae7f8725a67
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rospkg/default.nix         | 62 +++++++++++++++++++
 .../python-modules/rospkg/setup-hook.sh       |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/rospkg/default.nix
 create mode 100644 pkgs/development/python-modules/rospkg/setup-hook.sh

diff --git a/pkgs/development/python-modules/rospkg/default.nix b/pkgs/development/python-modules/rospkg/default.nix
new file mode 100644
index 000000000000..cc446dfff347
--- /dev/null
+++ b/pkgs/development/python-modules/rospkg/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rospkg,
+  catkin-pkg,
+  pyyaml,
+  distro,
+  pytestCheckHook,
+  nix-update-script,
+  testers,
+}:
+
+buildPythonPackage rec {
+  pname = "rospkg";
+  version = "1.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ros-infrastructure";
+    repo = "rospkg";
+    tag = version;
+    hash = "sha256-b++/sa3rRaSqyMRQeju+cr6ENJZ0m0HbCA7Ep05Kcc4=";
+  };
+
+  dependencies = [
+    catkin-pkg
+    pyyaml
+    distro
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+  disabledTests = [
+    # Requires distutils
+    "test_rospkg_os_detect"
+  ];
+
+  setupHook = ./setup-hook.sh;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.helpTest = testers.runCommand {
+      name = "rospkg";
+      script = ''
+        rospkg --help
+        touch $out
+      '';
+      nativeBuildInputs = [ rospkg ];
+    };
+  };
+
+  meta = {
+    description = "Library for retrieving information about ROS packages and stacks";
+    homepage = "https://wiki.ros.org/rospkg";
+    mainProgram = "rosversion";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/rospkg/setup-hook.sh b/pkgs/development/python-modules/rospkg/setup-hook.sh
new file mode 100644
index 000000000000..cb4a79899a71
--- /dev/null
+++ b/pkgs/development/python-modules/rospkg/setup-hook.sh
@@ -0,0 +1 @@
+export ROS_OS_OVERRIDE=nixos
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9430ec06372..6e6d7278d124 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14304,6 +14304,8 @@ self: super: with self; {
 
   ropper = callPackage ../development/python-modules/ropper { };
 
+  rospkg = callPackage ../development/python-modules/rospkg { };
+
   rotary-embedding-torch = callPackage ../development/python-modules/rotary-embedding-torch { };
 
   rouge-score = callPackage ../development/python-modules/rouge-score { };
