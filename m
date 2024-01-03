From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] pythonPackages.flask-multipass: init at 0.5.2
Date: Wed, 03 Jan 2024 12:12:15 +0000
Message-ID: <278472.patch.7892ed701594@nixpkgs.nixlore.dev>
In-Reply-To: <278472@nixpkgs.nixlore.dev>
References: <278472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278472/commits/7892ed701594b2cc3271ce71efd7a99ebe5800a7
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-multipass/default.nix               | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-multipass/default.nix

diff --git a/pkgs/development/python-modules/flask-multipass/default.nix b/pkgs/development/python-modules/flask-multipass/default.nix
new file mode 100644
index 000000000000..4788418479ea
--- /dev/null
+++ b/pkgs/development/python-modules/flask-multipass/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "flask-multipass";
+  version = "0.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "indico";
+    repo = "flask-multipass";
+    rev = "v${version}";
+    hash = "sha256-mGdynmVE7uZYt0FptDBOtnarOEHC0g/ANWI/Z1YbdaI=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  propagatedBuildInputs = [
+    python3.pkgs.flask
+  ];
+
+  pythonImportsCheck = [ "flask_multipass" ];
+
+  meta = with lib; {
+    description = "Multi-backend authentication system for Flask";
+    homepage = "https://github.com/indico/flask-multipass";
+    changelog = "https://github.com/indico/flask-multipass/blob/${src.rev}/CHANGES.rst";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ thubrecht ];
+    mainProgram = "flask-multipass";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b41a7f6039bb..496ba79fe6dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4267,6 +4267,8 @@ self: super: with self; {
 
   flask-mongoengine = callPackage ../development/python-modules/flask-mongoengine { };
 
+  flask-multipass = callPackage ../development/python-modules/flask-multipass { };
+
   flask-mysqldb = callPackage ../development/python-modules/flask-mysqldb { };
 
   flask-openid = callPackage ../development/python-modules/flask-openid { };
