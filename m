From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/22] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Thu, 06 Mar 2025 09:52:54 +0000
Message-ID: <387549.patch.60362de6e372@nixpkgs.nixlore.dev>
In-Reply-To: <387549@nixpkgs.nixlore.dev>
References: <387549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387549/commits/60362de6e372cdf147a6d703f25c2c6a32a9062c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/default.nix | 32 ++++++++++++++++++++++++++
 pkgs/by-name/is/isobiscuit/package.nix | 32 --------------------------
 2 files changed, 32 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/is/isobiscuit/default.nix
 delete mode 100644 pkgs/by-name/is/isobiscuit/package.nix

diff --git a/pkgs/by-name/is/isobiscuit/default.nix b/pkgs/by-name/is/isobiscuit/default.nix
new file mode 100644
index 000000000000..c797bf63002e
--- /dev/null
+++ b/pkgs/by-name/is/isobiscuit/default.nix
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
diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
deleted file mode 100644
index c797bf63002e..000000000000
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  python3Packages,
-  ...
-}:
-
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
-}
