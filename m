From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python311Packages.celery-batches: init at 0.9
Date: Thu, 02 May 2024 23:21:47 +0000
Message-ID: <308647.patch.d85d6e5116d1@nixpkgs.nixlore.dev>
In-Reply-To: <308647@nixpkgs.nixlore.dev>
References: <308647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308647/commits/d85d6e5116d115d7b8c0ec7b3ffd4b142daa81a6
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/celery-batches/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/celery-batches/default.nix

diff --git a/pkgs/development/python-modules/celery-batches/default.nix b/pkgs/development/python-modules/celery-batches/default.nix
new file mode 100644
index 000000000000..053bb397b325
--- /dev/null
+++ b/pkgs/development/python-modules/celery-batches/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, setuptools
+, wheel
+, celery
+}:
+
+buildPythonPackage rec {
+  pname = "celery-batches";
+  version = "0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "clokep";
+    repo = "celery-batches";
+    rev = "v${version}";
+    hash = "sha256-w7k8VPtJf9VRB8lJC/ENk3kIMPITd+qRIXm1KrCktgc=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    celery
+  ];
+
+  pythonImportsCheck = [ "celery_batches" ];
+
+  meta = {
+    description = "Celery Batches allows processing of multiple Celery task requests together";
+    homepage = "https://github.com/clokep/celery-batches";
+    changelog = "https://github.com/clokep/celery-batches/blob/${src.rev}/CHANGELOG.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    mainProgram = "celery-batches";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 871185519964..5945c9116903 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2003,6 +2003,8 @@ self: super: with self; {
 
   celery = callPackage ../development/python-modules/celery { };
 
+  celery-batches = callPackage ../development/python-modules/celery-batches { };
+
   celery-redbeat = callPackage ../development/python-modules/celery-redbeat { };
 
   celery-singleton = callPackage ../development/python-modules/celery-singleton { };
