From: =?utf-8?q?Joshua_Kobsch=C3=A4tzki?= <kobschaetzki@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python3Packages.django-rq3: init at 3.0
Date: Wed, 25 Dec 2024 00:52:36 +0000
Message-ID: <368036.patch.bd2f6893cf14@nixpkgs.nixlore.dev>
In-Reply-To: <368036@nixpkgs.nixlore.dev>
References: <368036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368036/commits/bd2f6893cf14b85a3da120be1a520f158a2ab584
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For new major version of rq, see previous commit in 368036.
This is an intermediate fix for netbox and may be removed in favor of
updating django-rq directly.
---
 .../python-modules/django-rq/3.nix            | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-rq/3.nix

diff --git a/pkgs/development/python-modules/django-rq/3.nix b/pkgs/development/python-modules/django-rq/3.nix
new file mode 100644
index 000000000000..9b34bb7b6847
--- /dev/null
+++ b/pkgs/development/python-modules/django-rq/3.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  isPy27,
+  fetchFromGitHub,
+  django,
+  redis,
+  rq2,
+  sentry-sdk,
+}:
+
+buildPythonPackage rec {
+  pname = "django-rq";
+  version = "3.0";
+  format = "setuptools";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "rq";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-5X3Fnud33SuC2dbM1dpSQRDF5s45AHk7/DVsQwzOmjg=";
+  };
+
+  propagatedBuildInputs = [
+    django
+    redis
+    rq2
+    sentry-sdk
+  ];
+
+  pythonImportsCheck = [ "django_rq" ];
+
+  meta = with lib; {
+    description = "Simple app that provides django integration for RQ (Redis Queue)";
+    homepage = "https://github.com/rq/django-rq";
+    changelog = "https://github.com/rq/django-rq/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b0fa7b0b197..18e119aeb654 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3617,6 +3617,8 @@ self: super: with self; {
 
   django-rq = callPackage ../development/python-modules/django-rq { };
 
+  django-rq3 = callPackage ../development/python-modules/django-rq/3.nix { };
+
   djangorestframework = callPackage ../development/python-modules/djangorestframework { };
 
   djangorestframework-dataclasses = callPackage ../development/python-modules/djangorestframework-dataclasses { };
