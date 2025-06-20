From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.html2pdf4doc: init at 0.0.18
Date: Fri, 20 Jun 2025 07:32:24 +0000
Message-ID: <418354.patch.2567b23144e3@nixpkgs.nixlore.dev>
In-Reply-To: <418354@nixpkgs.nixlore.dev>
References: <418354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418354/commits/2567b23144e3368396e61f507721412fc50e94bc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/html2pdf4doc/default.nix   | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/html2pdf4doc/default.nix

diff --git a/pkgs/development/python-modules/html2pdf4doc/default.nix b/pkgs/development/python-modules/html2pdf4doc/default.nix
new file mode 100644
index 000000000000..405b32b23b02
--- /dev/null
+++ b/pkgs/development/python-modules/html2pdf4doc/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  requests,
+  selenium,
+  versionCheckHook,
+  webdriver-manager,
+}:
+
+buildPythonPackage rec {
+  pname = "html2pdf4doc";
+  version = "0.0.18";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-wxn0fyUuPE9ctz3CI25EmUH8YybQ9dkrZIM6FGJBb9s=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    requests
+    selenium
+    webdriver-manager
+  ];
+
+  pythonImportsCheck = [ "html2pdf4doc" ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "-v";
+
+  meta = {
+    description = "Python client for HTML2PDF4Doc JavaScript library";
+    homepage = "https://pypi.org/project/html2pdf4doc";
+    mainProgram = "html2pdf4doc";
+    # This software is licensed under the Apache License, Version 2.0
+    # when used within the StrictDoc project.
+    # For all other uses, including standalone or third-party projects,
+    # the licensing terms are to be determined (TBD) and will be clarified
+    # in a future update.
+    # https://github.com/mettta/html2pdf4doc_python/blob/0.0.18/LICENSE
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b091dda03be..4186eb7bec0c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6553,6 +6553,8 @@ self: super: with self; {
 
   html2image = callPackage ../development/python-modules/html2image { };
 
+  html2pdf4doc = callPackage ../development/python-modules/html2pdf4doc { };
+
   html2text = callPackage ../development/python-modules/html2text { };
 
   html5-parser = callPackage ../development/python-modules/html5-parser { };
