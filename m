From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwncat: modernize
Date: Thu, 24 Oct 2024 19:06:53 +0000
Message-ID: <350996.patch.8c6f7c8e5d04@nixpkgs.nixlore.dev>
In-Reply-To: <350996@nixpkgs.nixlore.dev>
References: <350996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350996/commits/8c6f7c8e5d0439e50a719d7903330cca278dd91a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwncat/package.nix     | 30 ++++++++++++++++++++++++++
 pkgs/tools/security/pwncat/default.nix | 25 ---------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 30 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/pw/pwncat/package.nix
 delete mode 100644 pkgs/tools/security/pwncat/default.nix

diff --git a/pkgs/by-name/pw/pwncat/package.nix b/pkgs/by-name/pw/pwncat/package.nix
new file mode 100644
index 000000000000..12b54f3a4738
--- /dev/null
+++ b/pkgs/by-name/pw/pwncat/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pwncat";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-x/h53zpYuuFTtzCEioiw4yTIt/jG2qFG5nz0WmxzYIg=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  # Tests requires to start containers
+  doCheck = false;
+
+  meta = with lib; {
+    description = "TCP/UDP communication suite";
+    homepage = "https://pwncat.org/";
+    changelog = "https://github.com/cytopia/pwncat/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+    mainProgram = "pwncat";
+  };
+}
diff --git a/pkgs/tools/security/pwncat/default.nix b/pkgs/tools/security/pwncat/default.nix
deleted file mode 100644
index 98b782bf194c..000000000000
--- a/pkgs/tools/security/pwncat/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib
-, buildPythonApplication
-, fetchPypi
-}:
-
-buildPythonApplication rec {
-  pname = "pwncat";
-  version = "0.1.2";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1230fdn5mx3wwr3a3nn6z2vwh973n248m11hnx9y3fjq7bgpky67";
-  };
-
-  # Tests requires to start containers
-  doCheck = false;
-
-  meta = with lib; {
-    description = "TCP/UDP communication suite";
-    mainProgram = "pwncat";
-    homepage = "https://pwncat.org/";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76d7a62e6b8d..9e9727edc746 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37583,8 +37583,6 @@ with pkgs;
 
   pyupgrade = with python3Packages; toPythonApplication pyupgrade;
 
-  pwncat = python3Packages.callPackage ../tools/security/pwncat { };
-
   pwntools = with python3Packages; toPythonApplication pwntools;
 
   putty = callPackage ../applications/networking/remote/putty {
