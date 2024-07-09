From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] django-autoslug: init 1.9.9
Date: Tue, 09 Jul 2024 16:14:43 +0000
Message-ID: <325891.patch.c2ebd7ba7ca1@nixpkgs.nixlore.dev>
In-Reply-To: <325891@nixpkgs.nixlore.dev>
References: <325891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325891/commits/c2ebd7ba7ca1c5a5e62719b097db1528b0ee7108
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-autoslug/default.nix               | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-autoslug/default.nix

diff --git a/pkgs/development/python-modules/django-autoslug/default.nix b/pkgs/development/python-modules/django-autoslug/default.nix
new file mode 100644
index 000000000000..7444d426386f
--- /dev/null
+++ b/pkgs/development/python-modules/django-autoslug/default.nix
@@ -0,0 +1,36 @@
+{
+  pkgs,
+  buildPythonPackage,
+  django,
+  fetchPypi,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "django-autoslug";
+  version = "1.9.9";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-efiOlDPByI2NPyvsYNZcqYv/r/bAcreKpf2Z0OhKE90=";
+  };
+
+  propagatedBuildInputs = [ django ];
+
+  # django.core.exceptions.ImproperlyConfigured: Requested setting AUTOSLUG_SLUGIFY_FUNCTION, but settings are not configured.
+  doCheck = false;
+
+  # django.core.exceptions.ImproperlyConfigured: Requested setting AUTOSLUG_SLUGIFY_FUNCTION, but settings are not configured.
+  # pythonImportsCheck = [ "autoslug" ];
+
+  meta = with pkgs.lib; {
+    description = "Reusable Django library that provides an improved automatic slug field";
+    homepage = "https://github.com/justinmayer/django-autoslug/";
+    changelog = "https://github.com/justinmayer/django-autoslug/blob/v${version}/CHANGELOG.rst";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9dcb43958cd0..4084dd8e5bf9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3405,6 +3405,8 @@ self: super: with self; {
 
   django-autocomplete-light = callPackage ../development/python-modules/django-autocomplete-light { };
 
+  django-autoslug = callPackage ../development/python-modules/django-autoslug { };
+
   django-axes = callPackage ../development/python-modules/django-axes { };
 
   django-bootstrap3 = callPackage ../development/python-modules/django-bootstrap3 { };
