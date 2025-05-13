From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.subtitle-parser: init at 2.0.1
Date: Tue, 13 May 2025 12:41:35 +0000
Message-ID: <406742.patch.035c092ae485@nixpkgs.nixlore.dev>
In-Reply-To: <406742@nixpkgs.nixlore.dev>
References: <406742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406742/commits/035c092ae4856b12cd4bd6691964b8608df83b9a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../subtitle-parser/default.nix               | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/subtitle-parser/default.nix

diff --git a/pkgs/development/python-modules/subtitle-parser/default.nix b/pkgs/development/python-modules/subtitle-parser/default.nix
new file mode 100644
index 000000000000..b10d988dd22b
--- /dev/null
+++ b/pkgs/development/python-modules/subtitle-parser/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  chardet,
+}:
+
+buildPythonPackage rec {
+  pname = "subtitle-parser";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "remram44";
+    repo = "subtitle-parser";
+    tag = "v${version}";
+    hash = "sha256-uqMedb/WSUaXUHccNTiin3S7V5dDMEaAxla/evIKU1E=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    chardet
+  ];
+
+  pythonImportsCheck = [
+    "subtitle_parser"
+  ];
+
+  # No test available
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/remram44/subtitle-parser/blob/${src.rev}/CHANGELOG.md";
+    description = "Parser for SRT and WebVTT subtitle files";
+    homepage = "https://github.com/remram44/subtitle-parser";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b57b65b78a53..d066b81c2b65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16816,6 +16816,8 @@ self: super: with self; {
 
   subprocess-tee = callPackage ../development/python-modules/subprocess-tee { };
 
+  subtitle-parser = callPackage ../development/python-modules/subtitle-parser { };
+
   subunit = callPackage ../development/python-modules/subunit {
     inherit (pkgs) subunit cppunit check;
   };
