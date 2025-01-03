From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3Packages.python-kadmin-rs: init at 0.5.2
Date: Fri, 03 Jan 2025 13:48:51 +0000
Message-ID: <370606.patch.645191b2dffb@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/645191b2dffb1d92b6dafd07a0cab745185aa716
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14f5d0dd5c89159b105889f98e718183d09acc4a)
---
 .../python-kadmin-rs/default.nix              | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-kadmin-rs/default.nix

diff --git a/pkgs/development/python-modules/python-kadmin-rs/default.nix b/pkgs/development/python-modules/python-kadmin-rs/default.nix
new file mode 100644
index 000000000000..25acb0f5eea7
--- /dev/null
+++ b/pkgs/development/python-modules/python-kadmin-rs/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  pkgs,
+  fetchFromGitHub,
+  rustPlatform,
+  pythonImportsCheckHook,
+  buildPythonPackage,
+
+  cargo,
+  rustc,
+  pkg-config,
+  sccache,
+  setuptools,
+  setuptools-rust,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "python-kadmin-rs";
+  version = "0.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "authentik-community";
+    repo = "kadmin-rs";
+    rev = "kadmin/version/${version}";
+    hash = "sha256-5sbYnEoT0/3BTJBipEy+DpIDbX6mRIpAE6CuAoJ5bw4=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    hash = "sha256-QLj7RDoyn8QzExUSnofT8XqHZmh72j87HlzOksBvk7Q=";
+  };
+
+  buildInputs = [
+    pkgs.krb5
+  ];
+
+  nativeBuildInputs = [
+    sccache
+    pkg-config
+    pythonImportsCheckHook
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-rust
+    setuptools-scm
+  ];
+
+  pythonImportsCheck = [
+    "kadmin"
+    "kadmin_local"
+  ];
+
+  meta = {
+    description = "Rust and Python interfaces to the Kerberos administration interface (kadm5)";
+    homepage = "https://github.com/authentik-community/kadmin-rs";
+    changelog = "https://github.com/authentik-community/kadmin-rs/releases/tag/kadmin%2Fversion%2F${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jvanbruegge ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28371083db5c..bdefb6796535 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10589,6 +10589,8 @@ self: super: with self; {
 
   python-juicenet = callPackage ../development/python-modules/python-juicenet { };
 
+  python-kadmin-rs = callPackage ../development/python-modules/python-kadmin-rs { };
+
   python-kasa = callPackage ../development/python-modules/python-kasa { };
 
   python-keycloak = callPackage ../development/python-modules/python-keycloak { };
