From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.kde-material-you-colors: init at 1.9.3
Date: Sun, 21 Jul 2024 06:21:44 +0000
Message-ID: <328834.patch.c74138d2164a@nixpkgs.nixlore.dev>
In-Reply-To: <328834@nixpkgs.nixlore.dev>
References: <328834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328834/commits/c74138d2164a3983fd3e4e8b05d42a19ccb41f36
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-material-you-colors/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/kde-material-you-colors/default.nix

diff --git a/pkgs/development/python-modules/kde-material-you-colors/default.nix b/pkgs/development/python-modules/kde-material-you-colors/default.nix
new file mode 100644
index 000000000000..5101b7830edb
--- /dev/null
+++ b/pkgs/development/python-modules/kde-material-you-colors/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  dbus-python,
+  numpy,
+  pillow,
+  materialyoucolor,
+}:
+
+buildPythonPackage rec {
+  pname = "kde-material-you-colors";
+  version = "1.9.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "luisbocanegra";
+    repo = "kde-material-you-colors";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-hew+aWbfWmqTsxsNx/0Ow0WZAVl0e6OyzDxcKm+nlzQ=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [
+    dbus-python
+    numpy
+    pillow
+    materialyoucolor
+  ];
+
+  pythonImportsCheck = [ "kde_material_you_colors" ];
+
+  doCheck = false; # no unittests, and would require KDE desktop environment
+
+  meta = {
+    homepage = "https://store.kde.org/p/2136963";
+    description = "Automatic color scheme generator from your wallpaper for KDE Plasma powered by Material You";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    mainProgram = "kde-material-you-colors";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0342015c5ae..365026ea4a9b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6510,6 +6510,8 @@ self: super: with self; {
 
   kconfiglib = callPackage ../development/python-modules/kconfiglib { };
 
+  kde-material-you-colors = callPackage ../development/python-modules/kde-material-you-colors { };
+
   keba-kecontact = callPackage ../development/python-modules/keba-kecontact { };
 
   keep = callPackage ../development/python-modules/keep { };
