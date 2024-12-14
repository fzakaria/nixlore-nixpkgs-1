From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python3Packages.ormsgpack: init at 1.7.0
Date: Sat, 14 Dec 2024 08:52:48 +0000
Message-ID: <365139.patch.22d9a501068b@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/22d9a501068b703d447039a410eb860ef7898df4
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ormsgpack/default.nix      | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/ormsgpack/default.nix

diff --git a/pkgs/development/python-modules/ormsgpack/default.nix b/pkgs/development/python-modules/ormsgpack/default.nix
new file mode 100644
index 000000000000..1db4344871f1
--- /dev/null
+++ b/pkgs/development/python-modules/ormsgpack/default.nix
@@ -0,0 +1,43 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  rustPlatform,
+}:
+buildPythonPackage rec {
+  pname = "ormsgpack";
+  version = "1.7.0";
+  src = fetchFromGitHub {
+    owner = "aviramha";
+    repo = "ormsgpack";
+    tag = version;
+    hash = "sha256-YVkG5XyJ3eBgAwvLwJaCcL+584NhGVFMZ4/XbQ9UZWc=";
+  };
+
+  pyproject = true;
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    hash = "sha256-8KSneEQ/yu/UocBs5ZiY17NMh/TGayrdQTKYqF1mmtY=";
+  };
+
+  # Enable nightly features for Rust compiler
+  RUSTC_BOOTSTRAP = 1;
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  pythonImportsCheck = [ "ormsgpack" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Msgpack serialization/deserialization library for Python, written in Rust using PyO3 and rust-msgpack";
+    homepage = "https://github.com/aviramha/ormsgpack";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dfa7e33e9b5f..299f1fb6e558 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10215,6 +10215,8 @@ self: super: with self; {
     alembic = pkgs.alembic;
   };
 
+  ormsgpack = callPackage ../development/python-modules/ormsgpack { };
+
   outlines = callPackage ../development/python-modules/outlines { };
 
   overly = callPackage ../development/python-modules/overly { };
