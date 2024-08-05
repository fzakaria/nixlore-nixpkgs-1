From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] moved package into packages
Date: Mon, 05 Aug 2024 04:06:26 +0000
Message-ID: <332392.patch.864c7537c998@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/864c7537c998f88221fdc14141dd3ffb511799c7
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/xnode-admin-service/default.nix | 35 ++++++++++++++++++++++++
 xnode-admin-service/default.nix          | 35 ------------------------
 2 files changed, 35 insertions(+), 35 deletions(-)
 create mode 100644 packages/xnode-admin-service/default.nix
 delete mode 100644 xnode-admin-service/default.nix

diff --git a/packages/xnode-admin-service/default.nix b/packages/xnode-admin-service/default.nix
new file mode 100644
index 000000000000..09a29d351c4d
--- /dev/null
+++ b/packages/xnode-admin-service/default.nix
@@ -0,0 +1,35 @@
+{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
+, lib ? pkgs.lib
+, stdenv ? pkgs.stdenv
+, python3Packages ? pkgs.python3Packages
+, fetchFromGitHub ? pkgs.fetchFromGitHub
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "xnode-admin";
+  version = "0.0.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "Openmesh-Network";
+    repo = pname;
+    rev = "8a6e20a74ee62ea88d3374d94de3dad7fa1abdb6";
+    sha256 = "1a16kf0rxvjmwhwgmflk3qffjcs82h3svm3z81xm9cqb7mhj4vbq"; # Unfinished commit
+  };
+
+  nativeBuildInputs = [
+    pkgs.python311Packages.hatchling
+  ];
+
+  propagatedBuildInputs = [
+    pkgs.python311Packages.gitpython
+  ];
+
+
+  meta = with lib; {
+      homepage = "https://openmesh.network/";
+      description = "Agent service for Xnode reconfiguration and management";
+      #license = with licenses; [ x ];
+      maintainers = with maintainers; [ harrys522 ];
+    };
+}
\ No newline at end of file
diff --git a/xnode-admin-service/default.nix b/xnode-admin-service/default.nix
deleted file mode 100644
index 09a29d351c4d..000000000000
--- a/xnode-admin-service/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
-, lib ? pkgs.lib
-, stdenv ? pkgs.stdenv
-, python3Packages ? pkgs.python3Packages
-, fetchFromGitHub ? pkgs.fetchFromGitHub
-}:
-
-python3Packages.buildPythonPackage rec {
-  pname = "xnode-admin";
-  version = "0.0.0";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "Openmesh-Network";
-    repo = pname;
-    rev = "8a6e20a74ee62ea88d3374d94de3dad7fa1abdb6";
-    sha256 = "1a16kf0rxvjmwhwgmflk3qffjcs82h3svm3z81xm9cqb7mhj4vbq"; # Unfinished commit
-  };
-
-  nativeBuildInputs = [
-    pkgs.python311Packages.hatchling
-  ];
-
-  propagatedBuildInputs = [
-    pkgs.python311Packages.gitpython
-  ];
-
-
-  meta = with lib; {
-      homepage = "https://openmesh.network/";
-      description = "Agent service for Xnode reconfiguration and management";
-      #license = with licenses; [ x ];
-      maintainers = with maintainers; [ harrys522 ];
-    };
-}
\ No newline at end of file
