From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pillow-avif-plugin: init at 1.4.3
Date: Tue, 04 Jun 2024 21:36:26 +0000
Message-ID: <317305.patch.af35527b83c1@nixpkgs.nixlore.dev>
In-Reply-To: <317305@nixpkgs.nixlore.dev>
References: <317305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317305/commits/af35527b83c1a57322d351a463f236b8ae18d3c1
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pillow-avif-plugin/default.nix            | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pillow-avif-plugin/default.nix

diff --git a/pkgs/development/python-modules/pillow-avif-plugin/default.nix b/pkgs/development/python-modules/pillow-avif-plugin/default.nix
new file mode 100644
index 000000000000..85368f7d35dd
--- /dev/null
+++ b/pkgs/development/python-modules/pillow-avif-plugin/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  python,
+  fetchPypi,
+  libavif,
+  setuptools,
+  wheel,
+  pillow,
+}:
+buildPythonPackage rec {
+  pname = "pillow-avif-plugin";
+  version = "1.4.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-o3e+lNWzgQ4H4CIYBkkOjhoojzjnIiVn2BCl2haxu80=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    libavif
+    pillow
+  ];
+
+  pythonImportsCheck = [ "pillow_avif" ];
+
+  meta = with lib; {
+    description = "Pillow plugin that adds avif support via libavif";
+    homepage = "https://github.com/fdintino/pillow-avif-plugin";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4bd1650d431..77b821e54386 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9839,6 +9839,8 @@ self: super: with self; {
     inherit (pkgs.xorg) libX11 libxcb;
   };
 
+  pillow-avif-plugin = callPackage ../development/python-modules/pillow-avif-plugin { };
+
   pillow-heif = callPackage ../development/python-modules/pillow-heif { };
 
   pillow-jpls = callPackage ../development/python-modules/pillow-jpls { };
