From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] python312Packages.rosdistro: init at 1.0.1
Date: Wed, 13 Nov 2024 09:08:59 +0000
Message-ID: <355629.patch.5a44f5358fd3@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629/commits/5a44f5358fd3616ee5b8b7e3da6747c53f5e5186
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rosdistro/default.nix      | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/rosdistro/default.nix

diff --git a/pkgs/development/python-modules/rosdistro/default.nix b/pkgs/development/python-modules/rosdistro/default.nix
new file mode 100644
index 000000000000..f84c39b970b1
--- /dev/null
+++ b/pkgs/development/python-modules/rosdistro/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rosdistro,
+  pyyaml,
+  setuptools,
+  catkin-pkg,
+  rospkg,
+  pytestCheckHook,
+  nix-update-script,
+  testers,
+}:
+
+buildPythonPackage rec {
+  pname = "rosdistro";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ros-infrastructure";
+    repo = "rosdistro";
+    tag = version;
+    hash = "sha256-ETsQzWsoGrThxNI/L3pWEzkhmrh+jpy/KIkojPMTkLw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyyaml
+    catkin-pkg
+    rospkg
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  doCheck = false; # Disabled until I can get distutils to be found in checkPhase
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.helpTest = testers.runCommand {
+      name = "rosdistro";
+      script = ''
+        rosdistro_build_cache --help
+        touch $out
+      '';
+      nativeBuildInputs = [ rosdistro ];
+    };
+  };
+
+  meta = {
+    description = "A tool to work with rosdistro files";
+    homepage = "https://wiki.ros.org/rosdistro";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      lopsided98
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e6d7278d124..7f28b08d09b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14304,6 +14304,8 @@ self: super: with self; {
 
   ropper = callPackage ../development/python-modules/ropper { };
 
+  rosdistro = callPackage ../development/python-modules/rosdistro { };
+
   rospkg = callPackage ../development/python-modules/rospkg { };
 
   rotary-embedding-torch = callPackage ../development/python-modules/rotary-embedding-torch { };
