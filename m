From: "Rodrigo Gryzinski" <contact@rogryza.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.django-sass-processor: init at 1.4
Date: Sun, 18 Feb 2024 14:49:01 +0000
Message-ID: <289760.patch.0d10ec32f2f1@nixpkgs.nixlore.dev>
In-Reply-To: <289760@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760/commits/0d10ec32f2f1dfd5c63c6ec002d06d0159b85ff3
X-GitHub-Login: RoGryza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-sass-processor/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-sass-processor/default.nix

diff --git a/pkgs/development/python-modules/django-sass-processor/default.nix b/pkgs/development/python-modules/django-sass-processor/default.nix
new file mode 100644
index 000000000000..6aa29dbfed31
--- /dev/null
+++ b/pkgs/development/python-modules/django-sass-processor/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, django
+, django-compressor
+, fetchFromGitHub
+, jinja2
+, libsass
+, pytestCheckHook
+, pytest-django
+}:
+
+buildPythonPackage rec {
+  pname = "django-sass-processor";
+  version = "1.4";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "jrief";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-kDhCJ/V2xwLqw3k0W1NLxUrxbvjuKGclWyAuFpGVyQU=";
+  };
+
+  propagatedBuildInputs = [
+    django
+    django-compressor
+    libsass
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    jinja2
+    django-compressor
+  ];
+
+  meta = with lib; {
+    description = "SASS processor to compile SCSS files into *.css, while rendering, or offline. ";
+    homepage = "https://github.com/jrief/django-sass-processor/tree/master";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rogryza ];
+  };
+}
+
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ed3c40caa3e..26110388a298 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3317,6 +3317,8 @@ self: super: with self; {
 
   django-reversion = callPackage ../development/python-modules/django-reversion { };
 
+  django-sass-processor = callPackage ../development/python-modules/django-sass-processor { };
+
   django-sekizai = callPackage ../development/python-modules/django-sekizai { };
 
   django-sesame = callPackage ../development/python-modules/django-sesame { };
