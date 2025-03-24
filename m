From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pcodec: init at 0.4.2
Date: Mon, 24 Mar 2025 23:50:11 +0000
Message-ID: <392913.patch.3730c68cd496@nixpkgs.nixlore.dev>
In-Reply-To: <392913@nixpkgs.nixlore.dev>
References: <392913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392913/commits/3730c68cd49632a42d1e3fad4d43abfff29f967b
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pcodec (or Pco) losslessly compresses and decompresses numerical
sequences with high compression ratio and moderately fast speed.

This adds the Python package.
---
 .../python-modules/pcodec/default.nix         | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pcodec/default.nix

diff --git a/pkgs/development/python-modules/pcodec/default.nix b/pkgs/development/python-modules/pcodec/default.nix
new file mode 100644
index 000000000000..88f6c37cf308
--- /dev/null
+++ b/pkgs/development/python-modules/pcodec/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  pytestCheckHook,
+
+  numpy,
+}:
+
+buildPythonPackage rec {
+  pname = "pcodec";
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pcodec";
+    repo = "pcodec";
+    tag = "v${version}";
+    hash = "sha256-xWGtTtjMz62LnZDpBtp3HWPW9JgDovObUVSxWM3t1Ng=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-91p0eoVRzc9S8pHRhAlRey4k4jW9IMttiH+9Joh91IQ=";
+  };
+
+  buildAndTestSubdir = "pco_python";
+
+  dependencies = [ numpy ];
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pcodec" ];
+
+  meta = {
+    description = "Lossless codec for numerical data";
+    homepage = "https://github.com/pcodec/pcodec";
+    changelog = "https://github.com/pcodec/pcodec/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      flokli
+    ];
+    badPlatforms = [
+      # Illegal instruction: 4
+      "x86_64-darwin"
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9abac7174fad..d42500f8352e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11428,6 +11428,8 @@ self: super: with self; {
 
   pcffont = callPackage ../development/python-modules/pcffont { };
 
+  pcodec = callPackage ../development/python-modules/pcodec { };
+
   pcodedmp = callPackage ../development/python-modules/pcodedmp { };
 
   pcpp = callPackage ../development/python-modules/pcpp { };
