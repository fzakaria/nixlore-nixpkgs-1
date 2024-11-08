From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyldavis: init at 3.4.1
Date: Fri, 08 Nov 2024 14:45:42 +0000
Message-ID: <354505.patch.9ab5d9043b6c@nixpkgs.nixlore.dev>
In-Reply-To: <354505@nixpkgs.nixlore.dev>
References: <354505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354505/commits/9ab5d9043b6c2a2deb68944b855b2b8171203997
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyldavis/default.nix       | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyldavis/default.nix

diff --git a/pkgs/development/python-modules/pyldavis/default.nix b/pkgs/development/python-modules/pyldavis/default.nix
new file mode 100644
index 000000000000..8b26af56615c
--- /dev/null
+++ b/pkgs/development/python-modules/pyldavis/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  funcy,
+  ipython,
+  jinja2,
+  joblib,
+  numpy,
+  pandas,
+  scikit-learn,
+  scipy,
+}:
+
+buildPythonPackage rec {
+  pname = "pyLDAvis";
+  version = "3.4.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "bmabey";
+    repo = "pyLDAvis";
+    rev = version;
+    sha256 = "sha256-WIQytds3PeU85l6ix2UUIwypjpM5rMZvQxiHx9BY91Y=";
+  };
+
+  propagatedBuildInputs = [
+    funcy
+    jinja2
+    joblib
+    ipython
+    numpy
+    pandas
+    scikit-learn
+    scipy
+  ];
+
+  pythonImportsCheck = [
+    "pyLDAvis"
+    "pyLDAvis.gensim_models"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/bmabey/pyLDAvis";
+    description = "Python library for interactive topic model visualization";
+    maintainers = with lib.maintainers; [ gm6k ];
+    license = licenses.bsd3;
+    sourceProvenance = with sourceTypes; [ fromSource ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6582ff759efb..2120bbfdd329 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10376,6 +10376,8 @@ self: super: with self; {
     inherit (pkgs) protobuf;
   };
 
+  pyldavis = callPackage ../development/python-modules/pyldavis { };
+
   pylddwrap = callPackage ../development/python-modules/pylddwrap { };
 
   pyloadapi = callPackage ../development/python-modules/pyloadapi { };
