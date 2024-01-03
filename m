From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] pythonPackages.flask-pluginengine: init at 0.5
Date: Wed, 03 Jan 2024 12:12:16 +0000
Message-ID: <278472.patch.44d345d90ccb@nixpkgs.nixlore.dev>
In-Reply-To: <278472@nixpkgs.nixlore.dev>
References: <278472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278472/commits/44d345d90ccb97b8f892e18f9f4c86f94d818322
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
index 496ba79fe6dd..6ecedb275c19 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4277,6 +4277,8 @@ self: super: with self; {
 
   flask-paranoid = callPackage ../development/python-modules/flask-paranoid { };
 
+  flask-pluginengine = callPackage ../development/python-modules/flask-pluginengine { };
+
   flask-principal = callPackage ../development/python-modules/flask-principal { };
 
   flask-pymongo = callPackage ../development/python-modules/flask-pymongo { };
