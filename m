From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/74] pyros-genmsg: init at 0.5.8
Date: Fri, 30 May 2025 07:00:09 +0000
Message-ID: <412266.patch.ac85c46a811f@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/ac85c46a811f2c300dd3ea62d38bb5051ac40d6d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PX4-Autopilot's uORB header generator (Tools/msg/px_generate_uorb_topic_files.py)
imports genmsg, pinned in its own requirements.txt as "pyros-genmsg" - the
real upstream ros/genmsg project's own PyPI distribution channel (same
authors/license/source, just a PyPI-specific setup.py that avoids an extra
catkin_pkg build dependency).

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../python-modules/pyros-genmsg/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyros-genmsg/default.nix

diff --git a/pkgs/development/python-modules/pyros-genmsg/default.nix b/pkgs/development/python-modules/pyros-genmsg/default.nix
new file mode 100644
index 000000000000..c43e71b01b1b
--- /dev/null
+++ b/pkgs/development/python-modules/pyros-genmsg/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  empy,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "pyros-genmsg";
+  version = "0.5.8";
+  pyproject = true;
+
+  # Only ever released to PyPI at this version; the GitHub tags of the real
+  # upstream (ros/genmsg) require catkin_pkg (a much larger ROS buildtool
+  # dependency chain) just to run its setup.py, whereas this PyPI sdist's
+  # setup.py reads the same upstream package.xml directly via stdlib xml,
+  # with no extra build dependency.
+  src = fetchPypi {
+    pname = "pyros_genmsg";
+    inherit version;
+    hash = "sha256-PBywfZxA+eYIcph+7Jg6rFvbWSDqd5gDA/scRsMI9Hg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ empy ];
+
+  pythonImportsCheck = [ "genmsg" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Standalone Python library for generating ROS message and service data structures";
+    homepage = "https://github.com/ros/genmsg";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f7868df7182..e9061a667777 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16222,6 +16222,8 @@ self: super: with self; {
 
   pyroma = callPackage ../development/python-modules/pyroma { };
 
+  pyros-genmsg = callPackage ../development/python-modules/pyros-genmsg { };
+
   pyroute2 = callPackage ../development/python-modules/pyroute2 { };
 
   pyrsistent = callPackage ../development/python-modules/pyrsistent { };
