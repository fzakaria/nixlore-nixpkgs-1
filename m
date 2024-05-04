From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] pythonPackages.flask-pluginengine: init at 0.5
Date: Sat, 04 May 2024 16:54:37 +0000
Message-ID: <309071.patch.2bf40ab437e1@nixpkgs.nixlore.dev>
In-Reply-To: <309071@nixpkgs.nixlore.dev>
References: <309071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309071/commits/2bf40ab437e10ffdbf7382855cce6e403ad40d7a
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-pluginengine/default.nix            | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-pluginengine/default.nix

diff --git a/pkgs/development/python-modules/flask-pluginengine/default.nix b/pkgs/development/python-modules/flask-pluginengine/default.nix
new file mode 100644
index 000000000000..9352ede95cc6
--- /dev/null
+++ b/pkgs/development/python-modules/flask-pluginengine/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "flask-pluginengine";
+  version = "0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "indico";
+    repo = "flask-pluginengine";
+    rev = "v${version}";
+    hash = "sha256-O41z1GYA4pau6UP2rw4aU4SMr3sXsn4yd+yMvVNwT0k=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+    python3.pkgs.importlib-metadata
+  ];
+
+  propagatedBuildInputs = [
+    python3.pkgs.flask
+  ];
+
+  pythonImportsCheck = [ "flask_pluginengine" ];
+
+  meta = with lib; {
+    description = "Plugin system for Flask applications";
+    homepage = "https://github.com/indico/flask-pluginengine";
+    changelog = "https://github.com/indico/flask-pluginengine/blob/${src.rev}/CHANGES.rst";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ thubrecht ];
+    mainProgram = "flask-pluginengine";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0c6951c0a536..e7e27283e30b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4319,6 +4319,8 @@ self: super: with self; {
 
   flask-paranoid = callPackage ../development/python-modules/flask-paranoid { };
 
+  flask-pluginengine = callPackage ../development/python-modules/flask-pluginengine { };
+
   flask-principal = callPackage ../development/python-modules/flask-principal { };
 
   flask-pymongo = callPackage ../development/python-modules/flask-pymongo { };
