From: "antares" <antares@alyr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools: fix #353830
Date: Thu, 07 Nov 2024 15:02:49 +0000
Message-ID: <354248.patch.a30431418a17@nixpkgs.nixlore.dev>
In-Reply-To: <354248@nixpkgs.nixlore.dev>
References: <354248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354248/commits/a30431418a174e798d994ccd9051776a82a38441
X-GitHub-Login: Antares0982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/setuptools/default.nix           | 11 ++++++++---
 .../python-modules/setuptools/str-fix.patch         | 13 +++++++++++++
 2 files changed, 21 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/setuptools/str-fix.patch

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 8b53de0a4890..9d7c8bcab440 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   python,
   wheel,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -20,9 +21,13 @@ buildPythonPackage rec {
     hash = "sha256-ZvhXfusayUHHFXl7ZBksFhxTi1p+Va6qAwq7Fo7Tg/s=";
   };
 
-  patches = [
-    ./tag-date.patch
-  ];
+  patches =
+    [
+      ./tag-date.patch
+    ]
+    ++ lib.optionals (pythonOlder "3.10") [
+      ./str-fix.patch
+    ];
 
   nativeBuildInputs = [ wheel ];
 
diff --git a/pkgs/development/python-modules/setuptools/str-fix.patch b/pkgs/development/python-modules/setuptools/str-fix.patch
new file mode 100644
index 000000000000..673492203f95
--- /dev/null
+++ b/pkgs/development/python-modules/setuptools/str-fix.patch
@@ -0,0 +1,13 @@
+diff --git a/setuptools/_vendor/importlib_metadata/__init__.py b/setuptools/_vendor/importlib_metadata/__init__.py
+index ed4813551..790513de1 100644
+--- a/setuptools/_vendor/importlib_metadata/__init__.py
++++ b/setuptools/_vendor/importlib_metadata/__init__.py
+@@ -836,7 +836,7 @@ class Prepared:
+         """
+         PEP 503 normalization plus dashes as underscores.
+         """
+-        return re.sub(r"[-_.]+", "-", name).lower().replace('-', '_')
++        return re.sub(r"[-_.]+", "-", str(name)).lower().replace('-', '_')
+ 
+     @staticmethod
+     def legacy_normalize(name):
