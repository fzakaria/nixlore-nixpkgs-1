From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.django-ninja-cursor-pagination: init at 0.1.0
Date: Thu, 22 May 2025 16:06:48 +0000
Message-ID: <409813.patch.9fcf26cd2d72@nixpkgs.nixlore.dev>
In-Reply-To: <409813@nixpkgs.nixlore.dev>
References: <409813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409813/commits/9fcf26cd2d72a1e4ec98b26b10cd3a4672daf1cc
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-ninja-cursor-pagination/default.nix

diff --git a/pkgs/development/python-modules/django-ninja-cursor-pagination/default.nix b/pkgs/development/python-modules/django-ninja-cursor-pagination/default.nix
new file mode 100644
index 000000000000..fe6d7fdcf040
--- /dev/null
+++ b/pkgs/development/python-modules/django-ninja-cursor-pagination/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  django,
+  django-ninja,
+  pytestCheckHook,
+  pytest-django,
+}:
+
+buildPythonPackage {
+  pname = "django-ninja-cursor-pagination";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kitware-resonant";
+    repo = "django-ninja-cursor-pagination";
+    rev = "2cc22187885b9a12956530a00e554c7a6012de63";
+    hash = "sha256-uZ+l/s70A8UG/HlSLIXW4r2WFM0Jj1Ep7fGoNdH9P5M=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    django
+    django-ninja
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
+
+  meta = {
+    description = "Django Ninja extension for cursor-based pagination";
+    homepage = "https://github.com/kitware-resonant/django-ninja-cursor-pagination";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ defelo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f43159224541..e250e400b0fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3831,6 +3831,10 @@ self: super: with self; {
 
   django-ninja = callPackage ../development/python-modules/django-ninja { };
 
+  django-ninja-cursor-pagination =
+    callPackage ../development/python-modules/django-ninja-cursor-pagination
+      { };
+
   django-oauth-toolkit = callPackage ../development/python-modules/django-oauth-toolkit { };
 
   django-organizations = callPackage ../development/python-modules/django-organizations { };
