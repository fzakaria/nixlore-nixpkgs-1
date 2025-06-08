From: "nothingnesses" <18732253+nothingnesses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openepub: init at version 0.0.9
Date: Sun, 08 Jun 2025 16:35:19 +0000
Message-ID: <415063.patch.080b4b6af87c@nixpkgs.nixlore.dev>
In-Reply-To: <415063@nixpkgs.nixlore.dev>
References: <415063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415063/commits/080b4b6af87c5c741accc48eab02833e55eff830
X-GitHub-Login: nothingnesses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openepub/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/openepub/default.nix

diff --git a/pkgs/development/python-modules/openepub/default.nix b/pkgs/development/python-modules/openepub/default.nix
new file mode 100644
index 000000000000..cd2c6a37f424
--- /dev/null
+++ b/pkgs/development/python-modules/openepub/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  beautifulsoup4,
+  xmltodict,
+  pytestCheckHook,
+}:
+let
+  version = "0.0.9";
+in
+buildPythonPackage {
+  inherit version;
+  pname = "openepub";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sakolkar";
+    repo = "openepub";
+    tag = "v${version}";
+    hash = "sha256-rk9tM2cC78O9icFpVu5ZH5RI4sbZXWlYOGWOSvwqhDU=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonRelaxDeps = [ "xmltodict" ];
+
+  dependencies = [
+    beautifulsoup4
+    xmltodict
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    "test_epub_get_text"
+    "test_epub_get_text_2"
+    "test_open_epub_from_stream"
+    "test_open_get_epub_obj_valid_path"
+  ];
+
+  pythonImportsCheck = [ "openepub" ];
+
+  meta = {
+    homepage = "https://github.com/sakolkar/openepub";
+    changelog = "https://github.com/sakolkar/openepub/releases/tag/v${version}";
+    description = "Python library to interact with EPUB files.";
+    license = lib.licenses.unlicense;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93047feac0ca..67816e883f4d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11562,6 +11562,8 @@ self: super: with self; {
 
   opendal = callPackage ../development/python-modules/opendal { };
 
+  openepub = callPackage ../development/python-modules/openepub { };
+
   openerz-api = callPackage ../development/python-modules/openerz-api { };
 
   openevsewifi = callPackage ../development/python-modules/openevsewifi { };
