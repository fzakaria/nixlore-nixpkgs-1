From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/36] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Mon, 17 Mar 2025 13:58:07 +0000
Message-ID: <390678.patch.9b4a52851b12@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/9b4a52851b12fdc8e3fc461a9ce49eb4c9d44791
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/default.nix | 33 +++++++-------------------
 pkgs/by-name/is/isobiscuit/package.nix | 32 +++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/is/isobiscuit/package.nix

diff --git a/pkgs/by-name/is/isobiscuit/default.nix b/pkgs/by-name/is/isobiscuit/default.nix
index c797bf63002e..138b8cb8c951 100644
--- a/pkgs/by-name/is/isobiscuit/default.nix
+++ b/pkgs/by-name/is/isobiscuit/default.nix
@@ -1,32 +1,15 @@
 {
   lib,
-  buildPythonPackage,
   fetchPypi,
+  buildPythonPackage,
   python3Packages,
-  ...
 }:
 
-buildPythonPackage rec {
-  pname = "isobiscuit";
-  version = "0.8.1";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1mjd2zks63d16hdcpj1dn85p44vx9xd8b4zyalgzbn0nj82223wn";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    requests
-    grpcio
-    grpcio-tools
-    pyyaml
-    colorama
-    poetry-core
-  ];
-
-  meta = with lib; {
-    description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits.";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ TrollMii ];
-  };
+import ./package.nix {
+  inherit
+    lib
+    fetchPypi
+    buildPythonPackage
+    python3Packages
+    ;
 }
diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
new file mode 100644
index 000000000000..c797bf63002e
--- /dev/null
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  python3Packages,
+  ...
+}:
+
+buildPythonPackage rec {
+  pname = "isobiscuit";
+  version = "0.8.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1mjd2zks63d16hdcpj1dn85p44vx9xd8b4zyalgzbn0nj82223wn";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    requests
+    grpcio
+    grpcio-tools
+    pyyaml
+    colorama
+    poetry-core
+  ];
+
+  meta = with lib; {
+    description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ TrollMii ];
+  };
+}
