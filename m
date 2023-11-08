From: "hexchen" <hexchen@lilwit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] automatix: init at 1.12.1
Date: Wed, 08 Nov 2023 12:39:38 +0000
Message-ID: <266261.patch.c83e4a338650@nixpkgs.nixlore.dev>
In-Reply-To: <266261@nixpkgs.nixlore.dev>
References: <266261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266261/commits/c83e4a33865016020e03f708aeaffe604ad2dd76
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/automatix/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/automatix/default.nix

diff --git a/pkgs/development/python-modules/automatix/default.nix b/pkgs/development/python-modules/automatix/default.nix
new file mode 100644
index 000000000000..c730207245a5
--- /dev/null
+++ b/pkgs/development/python-modules/automatix/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, pyyaml
+, importlib-metadata
+, withBundlewrap ? true, bundlewrap
+, withBundlewrapTeamvault ? withBundlewrap, bundlewrap-teamvault
+, pytest
+}:
+
+assert withBundlewrapTeamvault -> withBundlewrap;
+
+buildPythonPackage rec {
+  pname = "automatix";
+  version = "1.12.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Lgft8lUUu8kKpoSutw7VxRz6Ktws2HG+0H7KfSoSFrA=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [ pyyaml importlib-metadata ]
+    ++ lib.optional withBundlewrap bundlewrap
+    ++ lib.optional withBundlewrapTeamvault bundlewrap-teamvault;
+
+  buildInputs = [ pytest ];
+
+  # Tests are currently broken
+  # Also, there's only integration tests requiring a docker setup
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "automatix"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/seibert-media/automatix";
+    description = "Automation wrapper for bash and python commands";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexchen ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c03327c9de0a..4cccf4ff9b0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18301,6 +18301,8 @@ with pkgs;
 
   autoadb = callPackage ../misc/autoadb { };
 
+  automatix = python3Packages.toPythonApplication python3Packages.automatix;
+
   ansible = ansible_2_15;
   ansible_2_15 = python3Packages.toPythonApplication python3Packages.ansible-core;
   ansible_2_14 = python3Packages.toPythonApplication (python3Packages.ansible-core.overridePythonAttrs (oldAttrs: rec {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d22a4b638426..e3ace97efe3f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -922,6 +922,8 @@ self: super: with self; {
 
   automate-home = callPackage ../development/python-modules/automate-home { };
 
+  automatix = callPackage ../development/python-modules/automatix { };
+
   automx2 = callPackage ../development/python-modules/automx2 { };
 
   autopage = callPackage ../development/python-modules/autopage { };
