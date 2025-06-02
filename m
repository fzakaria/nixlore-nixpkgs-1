From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.django-probes: init at 1.7.0
Date: Mon, 02 Jun 2025 19:31:10 +0000
Message-ID: <413335.patch.8833a572c2c2@nixpkgs.nixlore.dev>
In-Reply-To: <413335@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335/commits/8833a572c2c2a8abfffbe35ad7f0a79293f61fa5
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-probes/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-probes/default.nix

diff --git a/pkgs/development/python-modules/django-probes/default.nix b/pkgs/development/python-modules/django-probes/default.nix
new file mode 100644
index 000000000000..e8952bb887d6
--- /dev/null
+++ b/pkgs/development/python-modules/django-probes/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  pytestCheckHook,
+  pytest-django,
+}:
+buildPythonPackage rec {
+  pname = "django-probes";
+  version = "1.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "painless-software";
+    repo = "django-probes";
+    rev = version;
+    hash = "sha256-n3GI7fNxZkR0ZrI843q0EjkSfSK4LpUox09FFpigJY8=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [
+    "django_probes"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
+
+  meta = {
+    description = "Django app to run database liveness probe in a Kubernetes project";
+    homepage = "https://github.com/painless-software/django-probes";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      LorenzBischof
+      jcollie
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ace00442c3d..263db1d385fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4074,6 +4074,8 @@ self: super: with self; {
     callPackage ../development/python-modules/django-postgresql-netfields
       { };
 
+  django-probes = callPackage ../development/python-modules/django-probes { };
+
   django-prometheus = callPackage ../development/python-modules/django-prometheus { };
 
   django-pwa = callPackage ../development/python-modules/django-pwa { };
