From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.typst: init at 0.12.2
Date: Mon, 13 Jan 2025 21:38:16 +0000
Message-ID: <373561.patch.9f8a8df9c5aa@nixpkgs.nixlore.dev>
In-Reply-To: <373561@nixpkgs.nixlore.dev>
References: <373561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373561/commits/9f8a8df9c5aa5f0ffb24442c59f2d607436ec6de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python binding to typst

https://github.com/messense/typst-py
---
 .../python-modules/typst/default.nix          | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/typst/default.nix

diff --git a/pkgs/development/python-modules/typst/default.nix b/pkgs/development/python-modules/typst/default.nix
new file mode 100644
index 000000000000..02d3cb375582
--- /dev/null
+++ b/pkgs/development/python-modules/typst/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  cargo,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  pythonOlder,
+  rustc,
+  rustPlatform,
+}:
+
+buildPythonPackage rec {
+  pname = "typst";
+  version = "0.12.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "messense";
+    repo = "typst-py";
+    tag = "v${version}";
+    hash = "sha256-vK55LoEc5BaS2tQwuLhXDnv8xiSOgk/ngU/gtbhZR2k=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-01kSin3da58rPTHRmjyj62nf6HshmD6ARbhUd3eBfV0=";
+  };
+
+  build-system = [
+    cargo
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  buildInputs = [ openssl ];
+
+  pythonImportsCheck = [ "typst" ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Python binding to typst";
+    homepage = "https://github.com/messense/typst-py";
+    changelog = "https://github.com/messense/typst-py/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d3a99d79a72..e6451bca9f8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17412,6 +17412,8 @@ self: super: with self; {
 
   typogrify = callPackage ../development/python-modules/typogrify { };
 
+  typst = callPackage ../development/python-modules/typst { };
+
   tzdata = callPackage ../development/python-modules/tzdata { };
 
   tzlocal = callPackage ../development/python-modules/tzlocal { };
