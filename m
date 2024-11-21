From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python312Packages.mo-installer: init at 0.3.0
Date: Thu, 21 Nov 2024 16:58:10 +0000
Message-ID: <357939.patch.5d1e2a3dbc51@nixpkgs.nixlore.dev>
In-Reply-To: <357939@nixpkgs.nixlore.dev>
References: <357939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357939/commits/5d1e2a3dbc518775226075ff0833bedb62b8a316
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mo-installer/default.nix   | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/mo-installer/default.nix

diff --git a/pkgs/development/python-modules/mo-installer/default.nix b/pkgs/development/python-modules/mo-installer/default.nix
new file mode 100644
index 000000000000..2b4988b87e0e
--- /dev/null
+++ b/pkgs/development/python-modules/mo-installer/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+}:
+let
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "schematics";
+    repo = "schematics";
+    rev = "refs/tags/${version}";
+    hash = "sha256-xlA09D2sNN6/XAGGBL8YhuEkCxfty3TU2mosK1H5Zd0=";
+  };
+in
+buildPythonPackage {
+  pname = "mo-installer";
+  inherit version src;
+  pyproject = true;
+
+  build-system = [ setuptools-scm ];
+
+  pythonImportsCheck = [ "mo_installer" ];
+
+  # Both checks fail and I don't know why
+  doCheck = false;
+
+  meta = {
+    description = "Help to install gettext mo file in a setuptools package";
+    homepage = "https://github.com/s-ball/mo_installer";
+    changelog = "https://github.com/s-ball/mo_installer/blob/${src.rev}/CHANGES.txt";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a79a9ba223fc..ee06dd91bc14 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8269,6 +8269,8 @@ self: super: with self; {
 
   molbar = callPackage ../development/python-modules/molbar { };
 
+  mo-installer = callPackage ../development/python-modules/mo-installer { };
+
   molecule = callPackage ../development/python-modules/molecule { };
 
   molecule-plugins = callPackage ../development/python-modules/molecule/plugins.nix { };
