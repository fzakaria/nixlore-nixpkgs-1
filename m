From: "Leandro Emmanuel Reina Kiperman" <leandro@kip93.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.flask-simpleldap: init at 2.0.0
Date: Sun, 03 Mar 2024 12:42:33 +0000
Message-ID: <293002.patch.34d4a3a83efa@nixpkgs.nixlore.dev>
In-Reply-To: <293002@nixpkgs.nixlore.dev>
References: <293002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293002/commits/34d4a3a83efa7ec5a7c345135ad06004d3f0fdd7
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-simpleldap/default.nix              | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-simpleldap/default.nix

diff --git a/pkgs/development/python-modules/flask-simpleldap/default.nix b/pkgs/development/python-modules/flask-simpleldap/default.nix
new file mode 100644
index 000000000000..9ba36f1b4d25
--- /dev/null
+++ b/pkgs/development/python-modules/flask-simpleldap/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  flask,
+  python-ldap,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "flask-simpleldap";
+  version = "2.0.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "alexferl";
+    repo = "flask-simpleldap";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-WcedTtEwaSc3BYFE3L0FZrtKKdbwk7r3qSPP8evtYlc=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+  dependencies = [
+    flask
+    python-ldap
+  ];
+
+  pythonImportsCheck = [ "flask_simpleldap" ];
+
+  meta = with lib; {
+    description = "LDAP authentication extension for Flask";
+    homepage = "https://github.com/alexferl/flask-simpleldap";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kip93 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ec548731554..2fade755f555 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4569,6 +4569,8 @@ self: super: with self; {
 
   flask-silk = callPackage ../development/python-modules/flask-silk { };
 
+  flask-simpleldap = callPackage ../development/python-modules/flask-simpleldap { };
+
   flask-sock = callPackage ../development/python-modules/flask-sock { };
 
   flask-socketio = callPackage ../development/python-modules/flask-socketio { };
