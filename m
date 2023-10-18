From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.flask-debugtoolbar: init at 0.13.1
Date: Wed, 18 Oct 2023 02:22:19 +0000
Message-ID: <261758.patch.fc1269f07e02@nixpkgs.nixlore.dev>
In-Reply-To: <261758@nixpkgs.nixlore.dev>
References: <261758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261758/commits/fc1269f07e02fed553b34b15b349ea4c6cf8a08b
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-debugtoolbar/default.nix            | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-debugtoolbar/default.nix

diff --git a/pkgs/development/python-modules/flask-debugtoolbar/default.nix b/pkgs/development/python-modules/flask-debugtoolbar/default.nix
new file mode 100644
index 000000000000..7776f6416775
--- /dev/null
+++ b/pkgs/development/python-modules/flask-debugtoolbar/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, flask
+, blinker
+, itsdangerous
+, werkzeug
+, markupsafe
+, fetchPypi
+, setuptools
+}:
+
+let
+  pname = "Flask-DebugToolbar";
+  version = "0.13.1";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-DCaqATqYE7iIaFe/DsJNKKtJQRSiZLrwbJUcrcTdDa4=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+  propagatedBuildInputs = [
+    flask
+    blinker
+    itsdangerous
+    werkzeug
+    markupsafe
+  ];
+
+  meta = with lib; {
+    description = "A toolbar overlay for debugging Flask applications";
+    homepage = "https://github.com/pallets-eco/flask-debugtoolbar";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jfvillablanca ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 800ee49e8b00..510f4975e988 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3964,6 +3964,8 @@ self: super: with self; {
 
   flask-cors = callPackage ../development/python-modules/flask-cors { };
 
+  flask-debugtoolbar = callPackage ../development/python-modules/flask-debugtoolbar { };
+
   flask-elastic = callPackage ../development/python-modules/flask-elastic { };
 
   flask-expects-json = callPackage ../development/python-modules/flask-expects-json { };
