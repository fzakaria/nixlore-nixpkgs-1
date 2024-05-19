From: "coastalwhite" <me@gburghoorn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.connectorx: init at 0.4.1
Date: Sun, 19 May 2024 12:46:47 +0000
Message-ID: <312884.patch.daa7ca66e663@nixpkgs.nixlore.dev>
In-Reply-To: <312884@nixpkgs.nixlore.dev>
References: <312884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312884/commits/daa7ca66e663c7ba53f07429152174623ada4caa
X-GitHub-Login: coastalwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/connectorx/default.nix     | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/connectorx/default.nix

diff --git a/pkgs/development/python-modules/connectorx/default.nix b/pkgs/development/python-modules/connectorx/default.nix
new file mode 100644
index 000000000000..b99c00000ca6
--- /dev/null
+++ b/pkgs/development/python-modules/connectorx/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  rustPlatform,
+  fetchFromGitHub,
+  krb5-c,
+  openssl,
+  libkrb5,
+}:
+buildPythonPackage rec {
+  pname = "connectorx";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sfu-db";
+    repo = "connector-x";
+    tag = "v${version}";
+    hash = "sha256-NqkLM5AZcFu3WMR2cx0zfVtvv0p4bes3c9l0UburjHI=";
+  };
+
+  sourceRoot = "${src.name}/connectorx-python";
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src sourceRoot;
+    name = "${pname}-python-${version}";
+    hash = "sha256-SCoL0X2ILAy/PAEyy9Ycb8kYcf3zokg7jcvr96NNHAI=";
+  };
+
+  env = {
+    # needed for openssl-sys
+    OPENSSL_NO_VENDOR = 1;
+    OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
+    OPENSSL_DIR = "${lib.getDev openssl}";
+  };
+
+  build-system = [
+    rustPlatform.maturinBuildHook
+  ];
+
+  nativeBuildInputs = [
+    krb5-c # needed for `krb5-config` during libgssapi-sys
+
+    rustPlatform.cargoSetupHook
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    libkrb5 # needed for libgssapi-sys
+    openssl # needed for openssl-sys
+  ];
+
+  # copied from deltalake
+  preCheck = ''
+    # In tests we want to use connectorx that we have built
+    rm -rf connectorx
+  '';
+  pythonImportsCheck = [ "connectorx" ];
+
+  meta = {
+    description = "Fastest library to load data from DB to DataFrames in Rust and Python";
+    homepage = "https://sfu-db.github.io/connector-x";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ coastalwhite ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2dcf414795ba..95a786d1342b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2176,6 +2176,10 @@ self: super: with self; {
 
   connection-pool = callPackage ../development/python-modules/connection-pool { };
 
+  connectorx = callPackage ../development/python-modules/connectorx {
+    krb5-c = pkgs.krb5;
+  };
+
   connio = callPackage ../development/python-modules/connio { };
 
   conway-polynomials = callPackage ../development/python-modules/conway-polynomials {};
