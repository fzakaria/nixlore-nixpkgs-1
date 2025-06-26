From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] btlejack: move to by-name
Date: Thu, 26 Jun 2025 18:49:33 +0000
Message-ID: <420313.patch.694c4b218040@nixpkgs.nixlore.dev>
In-Reply-To: <420313@nixpkgs.nixlore.dev>
References: <420313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420313/commits/694c4b2180407f447d2d4e3432de378cf3101bad
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/btlejack/default.nix | 34 --------------------
 pkgs/by-name/bt/btlejack/package.nix         | 34 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/radio/btlejack/default.nix
 create mode 100644 pkgs/by-name/bt/btlejack/package.nix

diff --git a/pkgs/applications/radio/btlejack/default.nix b/pkgs/applications/radio/btlejack/default.nix
deleted file mode 100644
index 50afe42db0b9..000000000000
--- a/pkgs/applications/radio/btlejack/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "btlejack";
-  version = "2.1.1";
-
-  src = fetchFromGitHub {
-    owner = "virtualabs";
-    repo = "btlejack";
-    tag = "v${version}";
-    sha256 = "sha256-Q6y9murV1o2i1sluqTVB5+X3B7ywFsI0ZvlJjHrHSpo=";
-  };
-
-  postPatch = ''
-    sed -i "s|^.*'argparse',$||" setup.py
-  '';
-
-  propagatedBuildInputs = [
-    python3Packages.pyserial
-    python3Packages.halo
-  ];
-
-  meta = {
-    homepage = "https://github.com/virtualabs/btlejack";
-    description = "Bluetooth Low Energy Swiss-army knife";
-    mainProgram = "btlejack";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ oxzi ];
-  };
-}
diff --git a/pkgs/by-name/bt/btlejack/package.nix b/pkgs/by-name/bt/btlejack/package.nix
new file mode 100644
index 000000000000..50afe42db0b9
--- /dev/null
+++ b/pkgs/by-name/bt/btlejack/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "btlejack";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "virtualabs";
+    repo = "btlejack";
+    tag = "v${version}";
+    sha256 = "sha256-Q6y9murV1o2i1sluqTVB5+X3B7ywFsI0ZvlJjHrHSpo=";
+  };
+
+  postPatch = ''
+    sed -i "s|^.*'argparse',$||" setup.py
+  '';
+
+  propagatedBuildInputs = [
+    python3Packages.pyserial
+    python3Packages.halo
+  ];
+
+  meta = {
+    homepage = "https://github.com/virtualabs/btlejack";
+    description = "Bluetooth Low Energy Swiss-army knife";
+    mainProgram = "btlejack";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ oxzi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09a5540fec3f..b2e41957124e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1961,8 +1961,6 @@ with pkgs;
 
   brasero = callPackage ../tools/cd-dvd/brasero/wrapper.nix { };
 
-  btlejack = python3Packages.callPackage ../applications/radio/btlejack { };
-
   bsh = fetchurl {
     url = "http://www.beanshell.org/bsh-2.0b5.jar";
     hash = "sha256-YjIZlWOAc1SzvLWs6z3BNlAvAixrDvdDmHqD9m/uWlw=";
