From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pyhon3Packages.lazrs: init at 0.7.0
Date: Wed, 09 Jul 2025 00:55:37 +0000
Message-ID: <423671.patch.780b0fcd9a37@nixpkgs.nixlore.dev>
In-Reply-To: <423671@nixpkgs.nixlore.dev>
References: <423671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423671/commits/780b0fcd9a372a448bdea76b66e24c8903c33bc2
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lazrs/default.nix          | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/lazrs/default.nix

diff --git a/pkgs/development/python-modules/lazrs/default.nix b/pkgs/development/python-modules/lazrs/default.nix
new file mode 100644
index 000000000000..f0c24b250675
--- /dev/null
+++ b/pkgs/development/python-modules/lazrs/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+}:
+buildPythonPackage rec {
+  pname = "lazrs";
+  version = "0.7.0";
+
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-UxkbNRwdn6RfdEcWmDhL9CveFFmTCWRfudTDU/D7fyQ=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    inherit pname version;
+    hash = "sha256-GVb34eznC5/TA/SpvDq9uJ9M3nUTfx0KyfRFd4WUyCI=";
+  };
+
+  pythonImportsCheck = [ "lazrs" ];
+
+  meta = {
+    description = "Python bindings for laz-rs";
+    homepage = "https://github.com/laz-rs/laz-rs-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      nh2
+      chpatrick
+    ];
+    teams = [ lib.teams.geospatial ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98a11e205415..55a970b938fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7875,6 +7875,8 @@ self: super: with self; {
 
   lazr-uri = callPackage ../development/python-modules/lazr-uri { };
 
+  lazrs = callPackage ../development/python-modules/lazrs { };
+
   lazy = callPackage ../development/python-modules/lazy { };
 
   lazy-imports = callPackage ../development/python-modules/lazy-imports { };
