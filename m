From: "Rodrigo Gryzinski" <contact@rogryza.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.mozilla-django-oidc: init at 4.0.1
Date: Sun, 18 Feb 2024 14:49:02 +0000
Message-ID: <289760.patch.a15a85f4a156@nixpkgs.nixlore.dev>
In-Reply-To: <289760@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760/commits/a15a85f4a1567a09e524562380c1ed8250dadf22
X-GitHub-Login: RoGryza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mozilla-django-oidc/default.nix           | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/mozilla-django-oidc/default.nix

diff --git a/pkgs/development/python-modules/mozilla-django-oidc/default.nix b/pkgs/development/python-modules/mozilla-django-oidc/default.nix
new file mode 100644
index 000000000000..37ba52c51a17
--- /dev/null
+++ b/pkgs/development/python-modules/mozilla-django-oidc/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, setuptools
+
+  # propagated
+, cryptography
+, django
+, djangorestframework
+, josepy
+, requests
+
+  # testing
+, mock
+}:
+
+buildPythonPackage rec {
+  pname = "mozilla-django-oidc";
+  version = "4.0.1";
+
+  src = fetchFromGitHub {
+    owner = "mozilla";
+    repo = "mozilla-django-oidc";
+    rev = "refs/tags/${version}";
+    hash = "sha256-72F1aLLIId+YClTrpOz3bL8LSq6ZhZjjtv8V/GJGkqs=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    cryptography
+    django
+    djangorestframework
+    josepy
+    requests
+  ];
+
+  checkPhase = ''
+    export PYTHONPATH=.:$PYTHONPATH
+    ${django}/bin/django-admin test
+  '';
+
+  pythonImportsCheck = [
+    "mozilla_django_oidc"
+  ];
+
+  DJANGO_SETTINGS_MODULE = "tests.settings";
+
+  nativeCheckInputs = [
+    mock
+  ];
+
+  meta = with lib; {
+    description = "A django OpenID Connect library";
+    homepage = "https://mozilla-django-oidc.readthedocs.io/en/stable/index.html";
+    changelog = "https://github.com/mozilla/mozilla-django-oidc/releases/tag/${version}";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ rogryza ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26110388a298..ed10b0e6f2ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7598,6 +7598,8 @@ self: super: with self; {
 
   mouseinfo = callPackage ../development/python-modules/mouseinfo { };
 
+  mozilla-django-oidc = callPackage ../development/python-modules/mozilla-django-oidc { };
+
   moviepy = callPackage ../development/python-modules/moviepy { };
 
   mox3 = callPackage ../development/python-modules/mox3 { };
