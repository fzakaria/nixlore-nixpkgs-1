From: "Dr. Jonathan Berrisch" <Jonathan@Berrisch.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.secretspec: init at 0.22.0
Date: Sat, 12 Dec 2026 13:32:28 +0000
Message-ID: <601349.patch.70d5be51253b@nixpkgs.nixlore.dev>
In-Reply-To: <601349@nixpkgs.nixlore.dev>
References: <601349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601349/commits/70d5be51253b979a63607af252171ec9ef6af7e3
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/secretspec/default.nix     | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/secretspec/default.nix

diff --git a/pkgs/development/python-modules/secretspec/default.nix b/pkgs/development/python-modules/secretspec/default.nix
new file mode 100644
index 000000000000..5e8daca23bab
--- /dev/null
+++ b/pkgs/development/python-modules/secretspec/default.nix
@@ -0,0 +1,76 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  rustPlatform,
+  cmake,
+  llvmPackages,
+  pkg-config,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "secretspec";
+  version = "0.22.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cachix";
+    repo = "secretspec";
+    tag = "v${version}";
+    hash = "sha256-87nFqYWoIu9G5gdzIkH/AsrF/cHDk6O4KG3UvFzduXw=";
+  };
+
+  postPatch = ''
+    cd secretspec-py
+  '';
+
+  cargoRoot = "..";
+  cargoDeps = rustPlatform.importCargoLock {
+    lockFile = src + "/Cargo.lock";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustPlatform.bindgenHook
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    llvmPackages.libclang.lib
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  preBuild = ''
+    unset AWS_LC_SYS_USE_SYSTEM
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    cd tests
+  '';
+
+  # The installed wheel already contains the extension. The upstream conftest
+  # rebuilds it with `maturin develop`, which is only needed for source trees.
+  pytestFlags = [
+    "--noconftest"
+  ];
+
+  pythonImportsCheck = [
+    "secretspec"
+  ];
+
+  meta = {
+    description = "Python bindings for SecretSpec, a declarative secrets manager.";
+    homepage = "https://github.com/cachix/secretspec";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ berrij ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dbdcd2a07b33..0efcda3fc9be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19236,6 +19236,8 @@ self: super: with self; {
 
   secp256k1 = callPackage ../development/python-modules/secp256k1 { inherit (pkgs) secp256k1; };
 
+  secretspec = callPackage ../development/python-modules/secretspec { };
+
   secretstorage = callPackage ../development/python-modules/secretstorage { };
 
   sectools = callPackage ../development/python-modules/sectools { };
