From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ps_mem: migrate to by-name
Date: Fri, 10 May 2024 02:47:44 +0000
Message-ID: <310491.patch.dc2ed8cac406@nixpkgs.nixlore.dev>
In-Reply-To: <310491@nixpkgs.nixlore.dev>
References: <310491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310491/commits/dc2ed8cac406047862bae5e290ad11e0f3c37319
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps_mem/package.nix   | 26 ++++++++++++++++++++++++++
 pkgs/tools/system/ps_mem/default.nix | 22 ----------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 26 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/ps/ps_mem/package.nix
 delete mode 100644 pkgs/tools/system/ps_mem/default.nix

diff --git a/pkgs/by-name/ps/ps_mem/package.nix b/pkgs/by-name/ps/ps_mem/package.nix
new file mode 100644
index 000000000000..c6cdbab67262
--- /dev/null
+++ b/pkgs/by-name/ps/ps_mem/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "ps_mem";
+  version = "3.14";
+
+  src = fetchFromGitHub {
+    owner = "pixelb";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-jCfPtPSky/QFk9Xo/tq3W7609Pie1yLC4iS4dqjCa+E=";
+  };
+
+  meta = {
+    description = "A utility to accurately report the in core memory usage for a program";
+    homepage = "https://github.com/pixelb/ps_mem";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    platforms = lib.platforms.linux;
+    mainProgram = "ps_mem";
+  };
+}
diff --git a/pkgs/tools/system/ps_mem/default.nix b/pkgs/tools/system/ps_mem/default.nix
deleted file mode 100644
index a50a2ef058e6..000000000000
--- a/pkgs/tools/system/ps_mem/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, python3Packages, fetchFromGitHub }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "ps_mem";
-  version = "3.14";
-
-  src = fetchFromGitHub {
-    owner = "pixelb";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-jCfPtPSky/QFk9Xo/tq3W7609Pie1yLC4iS4dqjCa+E=";
-  };
-
-  meta = with lib; {
-    description = "A utility to accurately report the in core memory usage for a program";
-    homepage = "https://github.com/pixelb/ps_mem";
-    license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [ sigmanificient ];
-    platforms = lib.platforms.linux;
-    mainProgram = "ps_mem";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a38897c6125b..04e73aa5b600 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6127,8 +6127,6 @@ with pkgs;
 
   poweralertd = callPackage ../tools/misc/poweralertd { };
 
-  ps_mem = callPackage ../tools/system/ps_mem { };
-
   pscale = callPackage ../development/tools/pscale { };
 
   pulsarctl = callPackage ../tools/admin/pulsarctl { };
