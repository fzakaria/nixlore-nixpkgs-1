From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python3Packages.django-autoslug: init at 1.9.9
Date: Sat, 01 Mar 2025 09:10:13 +0000
Message-ID: <386013.patch.203231b708ef@nixpkgs.nixlore.dev>
In-Reply-To: <386013@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013/commits/203231b708efd9a2a349cc8c31610be5bc369689
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-autoslug/default.nix               | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-autoslug/default.nix

diff --git a/pkgs/development/python-modules/django-autoslug/default.nix b/pkgs/development/python-modules/django-autoslug/default.nix
new file mode 100644
index 000000000000..c9749a1c90da
--- /dev/null
+++ b/pkgs/development/python-modules/django-autoslug/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  django,
+  django-modeltranslation,
+}:
+
+buildPythonPackage rec {
+  pname = "django-autoslug";
+  version = "1.9.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "justinmayer";
+    repo = "django-autoslug";
+    tag = "v${version}";
+    hash = "sha256-IRLY4VaKYXVkSgU/zdY+PSmGrcFB2FlE5L7j0FqisRM=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [ django ];
+
+  nativeCheckInputs = [ django-modeltranslation ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    python run_tests.py
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "AutoSlugField for Django";
+    homepage = "https://github.com/justinmayer/django-autoslug";
+    changelog = "https://github.com/justinmayer/django-autoslug/blob/v${version}/CHANGELOG.rst";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ defelo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa170b2472d6..a63b22ddf785 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3456,6 +3456,8 @@ self: super: with self; {
 
   django-autocomplete-light = callPackage ../development/python-modules/django-autocomplete-light { };
 
+  django-autoslug = callPackage ../development/python-modules/django-autoslug { };
+
   django-axes = callPackage ../development/python-modules/django-axes { };
 
   django-bootstrap3 = callPackage ../development/python-modules/django-bootstrap3 { };
