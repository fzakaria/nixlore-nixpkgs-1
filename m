From: "wchresta" <34962284+wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rectangle-packer: init at 2024-10-26
Date: Sat, 22 Feb 2025 23:33:16 +0000
Message-ID: <384365.patch.66fcb2310472@nixpkgs.nixlore.dev>
In-Reply-To: <384365@nixpkgs.nixlore.dev>
References: <384365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384365/commits/66fcb2310472fb896a939ee2d94100f4886da683
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version at current head allows easier handling
of the cython dependency, as it has no <3.0.0 qualifier.

Thus, we choose to import the paricular version at
2024-10-26 instead of 2.0.2 which is currently on pypi.
---
 .../rectangle-packer/default.nix              | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/rectangle-packer/default.nix

diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
new file mode 100644
index 000000000000..046cf52be7d9
--- /dev/null
+++ b/pkgs/development/python-modules/rectangle-packer/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build system
+  cython,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "rectangle-packer";
+  version = "2024-10-26";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Penlect";
+    repo = "rectangle-packer";
+    rev = "46fa636fc8637081845151b4a0b16e8f60a57638";
+    sha256 = "sha256-9mXfa9tDB2QE6hHxOxk9XvUjiov0dUBX54X4uRxwSvQ=";
+  };
+
+  build-system = [ cython setuptools ];
+
+  dependencies = [ ];
+
+  nativeCheckInputs = [ ];
+
+  pythonImportsCheck = [ "rpack" ];
+
+  meta = with lib; {
+    description = "A Python module for rectangle packing utilities.";
+    homepage = "https://github.com/Penlect/rectangle-packer";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29bda8128749..c3c0bcd934e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7936,6 +7936,8 @@ self: super: with self; {
 
   rtmixer = callPackage ../development/python-modules/rtmixer { };
 
+  rectangle-packer = callPackage ../development/python-modules/rectangle-packer { };
+
   regress = callPackage ../development/python-modules/regress { };
 
   macaroonbakery = callPackage ../development/python-modules/macaroonbakery { };
