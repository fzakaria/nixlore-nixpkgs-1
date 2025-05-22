From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.django-ltree: init at 0.6.0
Date: Thu, 22 May 2025 20:08:52 +0000
Message-ID: <409878.patch.77927c92982f@nixpkgs.nixlore.dev>
In-Reply-To: <409878@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878/commits/77927c92982fd1f97d4839e2d8e3f86d72828c4a
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-ltree/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-ltree/default.nix

diff --git a/pkgs/development/python-modules/django-ltree/default.nix b/pkgs/development/python-modules/django-ltree/default.nix
new file mode 100644
index 000000000000..dcc0f5e59489
--- /dev/null
+++ b/pkgs/development/python-modules/django-ltree/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-ltree";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mariocesar";
+    repo = "django-ltree";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XN2znH9bNU8jaY2HC8qmSR6VqShcEFGAtNtb/5aLgic=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  pythonImportsCheck = [
+    "django_ltree"
+  ];
+
+  meta = {
+    description = "An ltree extension implementation to support hierarchical tree-like data using the native Postgres extension ltree in django models";
+    homepage = "https://github.com/mariocesar/django-ltree";
+    changelog = "https://github.com/mariocesar/django-ltree/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93360c36724f..8ac3bcb9dbcd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4272,6 +4272,8 @@ self: super: with self; {
     callPackage ../development/python-modules/django-login-required-middleware
       { };
 
+  django-ltree = callPackage ../development/python-modules/django-ltree { };
+
   django-mailbox = callPackage ../development/python-modules/django-mailbox { };
 
   django-mailman3 = callPackage ../development/python-modules/django-mailman3 { };
