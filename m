From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] python3Packages.mock-django: init at 0.6.10
Date: Sat, 01 Mar 2025 09:10:12 +0000
Message-ID: <386013.patch.059e4a4932d0@nixpkgs.nixlore.dev>
In-Reply-To: <386013@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013/commits/059e4a4932d0e224fbc5c2d36916f135c793e3ed
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mock-django/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/mock-django/default.nix

diff --git a/pkgs/development/python-modules/mock-django/default.nix b/pkgs/development/python-modules/mock-django/default.nix
new file mode 100644
index 000000000000..6101b1d71339
--- /dev/null
+++ b/pkgs/development/python-modules/mock-django/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  django,
+  mock,
+}:
+
+buildPythonPackage {
+  pname = "mock-django";
+  version = "0.6.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dcramer";
+    repo = "mock-django";
+    rev = "1168d3255e0d67fbf74a9c71feaccbdafef59d21";
+    hash = "sha256-sjrRxu2754sAaXZRlAfBhdLFHqiRlqPHVPQv4B6oArw=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    django
+    mock
+  ];
+
+  # tests are based on nose, which is not supported anymore
+  doCheck = false;
+
+  meta = {
+    description = "Simple library for mocking certain Django behavior, such as the ORM";
+    homepage = "https://github.com/dcramer/mock-django";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ defelo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9263045ae0fa..fa170b2472d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8503,6 +8503,8 @@ self: super: with self; {
 
   mockito = callPackage ../development/python-modules/mockito { };
 
+  mock-django = callPackage ../development/python-modules/mock-django { };
+
   mock-open = callPackage ../development/python-modules/mock-open { };
 
   mock-services = callPackage ../development/python-modules/mock-services { };
