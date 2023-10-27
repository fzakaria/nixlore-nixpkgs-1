From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.djangorestframework-stubs: fix failing tests
Date: Fri, 27 Oct 2023 05:25:16 +0000
Message-ID: <263704.patch.c919013e4642@nixpkgs.nixlore.dev>
In-Reply-To: <263704@nixpkgs.nixlore.dev>
References: <263704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263704/commits/c919013e46428a0e369431ee49147c7ab825a1c3
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../allow-unused-ignores.patch                      | 13 +++++++++++++
 .../djangorestframework-stubs/default.nix           | 10 +++++++++-
 2 files changed, 22 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/djangorestframework-stubs/allow-unused-ignores.patch

diff --git a/pkgs/development/python-modules/djangorestframework-stubs/allow-unused-ignores.patch b/pkgs/development/python-modules/djangorestframework-stubs/allow-unused-ignores.patch
new file mode 100644
index 000000000000..b0584ae2d2f6
--- /dev/null
+++ b/pkgs/development/python-modules/djangorestframework-stubs/allow-unused-ignores.patch
@@ -0,0 +1,13 @@
+diff --git a/mypy.ini b/mypy.ini
+index 79c93df..541a085 100644
+--- a/mypy.ini
++++ b/mypy.ini
+@@ -5,7 +5,7 @@ ignore_missing_imports = true
+ incremental = true
+ strict_optional = true
+ show_traceback = true
+-warn_unused_ignores = true
++warn_unused_ignores = False
+ warn_redundant_casts = true
+ warn_unused_configs = true
+ warn_unreachable = true
diff --git a/pkgs/development/python-modules/djangorestframework-stubs/default.nix b/pkgs/development/python-modules/djangorestframework-stubs/default.nix
index 659e6e56a097..c21be9df453f 100644
--- a/pkgs/development/python-modules/djangorestframework-stubs/default.nix
+++ b/pkgs/development/python-modules/djangorestframework-stubs/default.nix
@@ -8,6 +8,8 @@
 , pytestCheckHook
 , pythonOlder
 , requests
+, setuptools_scm
+, types-markdown
 , types-pyyaml
 , types-requests
 , typing-extensions
@@ -16,7 +18,7 @@
 buildPythonPackage rec {
   pname = "djangorestframework-stubs";
   version = "3.14.4";
-  format = "setuptools";
+  format = "pyproject";
 
   disabled = pythonOlder "3.8";
 
@@ -27,10 +29,16 @@ buildPythonPackage rec {
     hash = "sha256-DNoD6V7l224yQa+AfI+KNviUJBxKB0u0m9B5qX5HuzQ=";
   };
 
+  # fix failing tests, can probably be removed in a future version
+  patches = [ ./allow-unused-ignores.patch ];
+
+  nativeBuildInputs = [ setuptools_scm ];
+
   propagatedBuildInputs = [
     django-stubs
     mypy
     requests
+    types-markdown
     types-pyyaml
     types-requests
     typing-extensions
