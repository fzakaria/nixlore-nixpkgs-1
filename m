From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] pythonPackages.flask-webpackext: init at 1.0.2
Date: Sat, 04 May 2024 16:54:42 +0000
Message-ID: <309071.patch.4d78d59ff939@nixpkgs.nixlore.dev>
In-Reply-To: <309071@nixpkgs.nixlore.dev>
References: <309071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309071/commits/4d78d59ff939c27af608d057120e7f1fc520df62
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-webpackext/default.nix              | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-webpackext/default.nix

diff --git a/pkgs/development/python-modules/flask-webpackext/default.nix b/pkgs/development/python-modules/flask-webpackext/default.nix
new file mode 100644
index 000000000000..0f23d1bd53d1
--- /dev/null
+++ b/pkgs/development/python-modules/flask-webpackext/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, python3
+, fetchFromGitHub
+, pywebpack
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "flask-webpackext";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "inveniosoftware";
+    repo = "flask-webpackext";
+    rev = "v${version}";
+    hash = "sha256-mwLGhvFzid7SUWQpCNeQyWb4ZZxSI5yic9Nq8AO++YE=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+    python3.pkgs.pytest-runner
+  ];
+
+  propagatedBuildInputs = [
+    python3.pkgs.flask
+    pywebpack
+  ];
+
+  pythonImportsCheck = [ "flask_webpackext" ];
+
+  meta = with lib; {
+    description = "Webpack integration for Flask";
+    homepage = "https://github.com/inveniosoftware/flask-webpackext";
+    changelog = "https://github.com/inveniosoftware/flask-webpackext/blob/${src.rev}/CHANGES.rst";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ thubrecht ];
+    mainProgram = "flask-webpackext";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6bde776cdb8..4a1b0e12674d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4365,6 +4365,8 @@ self: super: with self; {
 
   flask-versioned = callPackage ../development/python-modules/flask-versioned { };
 
+  flask-webpackext = callPackage ../development/python-modules/flask-webpackext { };
+
   flask-wtf = callPackage ../development/python-modules/flask-wtf { };
 
   flatbuffers = callPackage ../development/python-modules/flatbuffers {
