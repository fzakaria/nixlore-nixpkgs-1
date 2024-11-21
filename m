From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.flask-apscheduler: init at 1.13.1
Date: Thu, 21 Nov 2024 16:58:09 +0000
Message-ID: <357939.patch.dcfbde9c18bd@nixpkgs.nixlore.dev>
In-Reply-To: <357939@nixpkgs.nixlore.dev>
References: <357939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357939/commits/dcfbde9c18bd812dadf3504238d41902440b9e63
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-apscheduler/default.nix             | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-apscheduler/default.nix

diff --git a/pkgs/development/python-modules/flask-apscheduler/default.nix b/pkgs/development/python-modules/flask-apscheduler/default.nix
new file mode 100644
index 000000000000..f5f78f889be4
--- /dev/null
+++ b/pkgs/development/python-modules/flask-apscheduler/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  setuptools,
+
+  flask,
+  apscheduler,
+  python-dateutil,
+
+  pytestCheckHook,
+}:
+let
+  version = "1.13.1";
+
+  src = fetchFromGitHub {
+    owner = "viniciuschiele";
+    repo = "flask-apscheduler";
+    rev = "refs/tags/${version}";
+    hash = "sha256-0gZueUuBBpKGWE6OCJiJL/EEIMqCVc3hgLKwIWFuSZI=";
+  };
+in
+buildPythonPackage {
+  pname = "flask-apscheduler";
+  inherit version src;
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    flask
+    apscheduler
+    python-dateutil
+  ];
+
+  pythonImportsCheck = [ "flask_apscheduler" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Adds APScheduler support to Flask";
+    homepage = "https://github.com/viniciuschiele/flask-apscheduler";
+    changelog = "https://github.com/viniciuschiele/flask-apscheduler/blob/${src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87ac1f528a7f..a79a9ba223fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4600,6 +4600,8 @@ self: super: with self; {
 
   flask-appbuilder = callPackage ../development/python-modules/flask-appbuilder { };
 
+  flask-apscheduler = callPackage ../development/python-modules/flask-apscheduler { };
+
   flask-assets = callPackage ../development/python-modules/flask-assets { };
 
   flask-babel = callPackage ../development/python-modules/flask-babel { };
