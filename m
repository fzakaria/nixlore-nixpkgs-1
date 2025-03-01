From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] python3Packages.celery-batches: init at 0.9
Date: Sat, 01 Mar 2025 09:10:17 +0000
Message-ID: <386013.patch.b8b8b735286f@nixpkgs.nixlore.dev>
In-Reply-To: <386013@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013/commits/b8b8b735286f8829f49242957c2c2736a671df9a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Defelo <mail@defelo.de>
---
 .../python-modules/celery-batches/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/celery-batches/default.nix

diff --git a/pkgs/development/python-modules/celery-batches/default.nix b/pkgs/development/python-modules/celery-batches/default.nix
new file mode 100644
index 000000000000..aeb6d86fd75c
--- /dev/null
+++ b/pkgs/development/python-modules/celery-batches/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  celery,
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
+    tag = "v${version}";
+    hash = "sha256-w7k8VPtJf9VRB8lJC/ENk3kIMPITd+qRIXm1KrCktgc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ celery ];
+
+  # requires a running celery
+  doCheck = false;
+
+  pythonImportsCheck = [ "celery_batches" ];
+
+  meta = {
+    description = "Allows processing of multiple Celery task requests together";
+    homepage = "https://github.com/clokep/celery-batches";
+    changelog = "https://github.com/clokep/celery-batches/blob/v${version}/CHANGELOG.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ defelo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c8d9d0251280..38bd07ad2254 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2157,6 +2157,8 @@ self: super: with self; {
 
   celery = callPackage ../development/python-modules/celery { };
 
+  celery-batches = callPackage ../development/python-modules/celery-batches { };
+
   celery-redbeat = callPackage ../development/python-modules/celery-redbeat { };
 
   celery-singleton = callPackage ../development/python-modules/celery-singleton { };
