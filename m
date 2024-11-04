From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.appimage: init at 1.0.0
Date: Mon, 04 Nov 2024 20:21:07 +0000
Message-ID: <353704.patch.132023e22340@nixpkgs.nixlore.dev>
In-Reply-To: <353704@nixpkgs.nixlore.dev>
References: <353704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353704/commits/132023e223405a165edac815261a56132d36d74b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AppImage start scripts

https://github.com/ssh-mitm/appimage
---
 .../python-modules/appimage/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/appimage/default.nix

diff --git a/pkgs/development/python-modules/appimage/default.nix b/pkgs/development/python-modules/appimage/default.nix
new file mode 100644
index 000000000000..c8de232e73c4
--- /dev/null
+++ b/pkgs/development/python-modules/appimage/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "appimage";
+  version = "1.0.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "ssh-mitm";
+    repo = "appimage";
+    rev = "refs/tags/${version}";
+    hash = "sha256-d8LwZ4iZ+fwFaBP/IFoKImI/TsYtVD0rllbYN9XP/es=";
+  };
+
+  build-system = [ hatchling ];
+
+  # Module has no test
+  doCheck = false;
+
+  pythonImportsCheck = [ "appimage" ];
+
+  meta = {
+    description = "AppImage start scripts";
+    homepage = "https://github.com/ssh-mitm/appimage";
+    changelog = "https://github.com/ssh-mitm/appimage/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40bc928f4361..13ddd086142d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -700,6 +700,8 @@ self: super: with self; {
 
   appdirs = callPackage ../development/python-modules/appdirs { };
 
+  appimage = callPackage ../development/python-modules/appimage { };
+
   apple-weatherkit = callPackage ../development/python-modules/apple-weatherkit { };
 
   applicationinsights = callPackage ../development/python-modules/applicationinsights { };
