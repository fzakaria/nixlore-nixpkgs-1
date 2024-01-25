From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] serles-acme: init at 1.1.0
Date: Thu, 25 Jan 2024 10:50:44 +0000
Message-ID: <283736.patch.2c5ea4289e58@nixpkgs.nixlore.dev>
In-Reply-To: <283736@nixpkgs.nixlore.dev>
References: <283736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283736/commits/2c5ea4289e5819e0ba5d224525f6f5f0ab7ce0d3
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/serles-acme/default.nix    | 53 +++++++++++++++++++
 .../serles-acme/remove-bin.patch              | 12 +++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/serles-acme/default.nix
 create mode 100644 pkgs/development/python-modules/serles-acme/remove-bin.patch

diff --git a/pkgs/development/python-modules/serles-acme/default.nix b/pkgs/development/python-modules/serles-acme/default.nix
new file mode 100644
index 000000000000..d0068ec718cd
--- /dev/null
+++ b/pkgs/development/python-modules/serles-acme/default.nix
@@ -0,0 +1,53 @@
+{ lib
+  , buildPythonPackage
+  , fetchFromGitHub
+  , flask
+  , flask-restful
+  , flask-sqlalchemy
+  , requests
+  , jwcrypto
+  , cryptography
+  , dnspython
+  , gunicorn
+  , pip
+}:
+
+buildPythonPackage rec {
+  pname = "serles-acme";
+  version = "1.1.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "dvtirol";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-dfEItEQqEAnpfbX5AW5a+ZnI7UmCyGCWfm92W+dCWEY=";
+  };
+
+  propagatedBuildInputs = [
+    flask
+    flask-restful
+    flask-sqlalchemy
+    requests
+    jwcrypto
+    cryptography
+    dnspython
+  ];
+
+  patches = [
+    # Remove bin/serles because it references a global config file
+    ./remove-bin.patch
+  ];
+
+  nativeCheckInputs = [
+    pip
+  ];
+
+  meta = with lib; {
+    homepage = src.meta.homepage;
+    description = "Pluggable ACME: a tiny ACME-CA implementation to enhance existing CA infrastructure";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ bouk ];
+    license = with licenses; [ gpl3Plus ];
+  };
+}
diff --git a/pkgs/development/python-modules/serles-acme/remove-bin.patch b/pkgs/development/python-modules/serles-acme/remove-bin.patch
new file mode 100644
index 000000000000..fcd8f35fd929
--- /dev/null
+++ b/pkgs/development/python-modules/serles-acme/remove-bin.patch
@@ -0,0 +1,12 @@
+diff --git a/setup.py b/setup.py
+index 403483f..e24ac01 100644
+--- a/setup.py
++++ b/setup.py
+@@ -13,7 +13,6 @@ setup(
+     version="1.1.0",
+     packages=find_packages(),
+     python_requires=">=3.6",
+-    scripts=["bin/serles"],
+     install_requires=[
+         "flask",
+         "Flask-RESTful",
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5de991d45483..2c6d3dbfb45f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13102,6 +13102,8 @@ self: super: with self; {
 
   serializable = callPackage ../development/python-modules/serializable { };
 
+  serles-acme = callPackage ../development/python-modules/serles-acme { };
+
   serpent = callPackage ../development/python-modules/serpent { };
 
   serpy = callPackage ../development/python-modules/serpy { };
