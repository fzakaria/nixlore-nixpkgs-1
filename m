From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.celery-batches: init at 0.8.1
Date: Sat, 27 Apr 2024 13:58:13 +0000
Message-ID: <307220.patch.7d7da0fb2dd4@nixpkgs.nixlore.dev>
In-Reply-To: <307220@nixpkgs.nixlore.dev>
References: <307220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307220/commits/7d7da0fb2dd49d69275c7b8b882517a6c26b88c5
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
index 000000000000..54df83fdfb1d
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
+  version = "0.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "clokep";
+    repo = "celery-batches";
+    rev = "v${version}";
+    hash = "sha256-tyLeulimbH7a1B5vC4qMJSC9sczejw6D99UnS/q7bpk=";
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
index 21d881d64262..cab4122b2940 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1954,6 +1954,8 @@ self: super: with self; {
 
   celery = callPackage ../development/python-modules/celery { };
 
+  celery-batches = callPackage ../development/python-modules/celery-batches { };
+
   celery-redbeat = callPackage ../development/python-modules/celery-redbeat { };
 
   celery-singleton = callPackage ../development/python-modules/celery-singleton { };
