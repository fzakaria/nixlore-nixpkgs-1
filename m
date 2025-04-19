From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swaytools: move to by-name
Date: Sat, 19 Apr 2025 03:05:48 +0000
Message-ID: <399933.patch.ea7f74c6c94c@nixpkgs.nixlore.dev>
In-Reply-To: <399933@nixpkgs.nixlore.dev>
References: <399933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399933/commits/ea7f74c6c94c1039819309a601add2e01d6c2041
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaytools/package.nix    | 33 ++++++++++++++++++++++++
 pkgs/tools/wayland/swaytools/default.nix | 33 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/sw/swaytools/package.nix
 delete mode 100644 pkgs/tools/wayland/swaytools/default.nix

diff --git a/pkgs/by-name/sw/swaytools/package.nix b/pkgs/by-name/sw/swaytools/package.nix
new file mode 100644
index 000000000000..45884093a7a2
--- /dev/null
+++ b/pkgs/by-name/sw/swaytools/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  slurp,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "swaytools";
+  version = "0.1.2";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "tmccombs";
+    repo = "swaytools";
+    rev = version;
+    sha256 = "sha256-UoWK53B1DNmKwNLFwJW1ZEm9dwMOvQeO03+RoMl6M0Q=";
+  };
+
+  nativeBuildInputs = with python3Packages; [ setuptools ];
+
+  propagatedBuildInputs = [ slurp ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/tmccombs/swaytools";
+    description = "Collection of simple tools for sway (and i3)";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ atila ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/wayland/swaytools/default.nix b/pkgs/tools/wayland/swaytools/default.nix
deleted file mode 100644
index 45884093a7a2..000000000000
--- a/pkgs/tools/wayland/swaytools/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  slurp,
-  nix-update-script,
-}:
-python3Packages.buildPythonApplication rec {
-  pname = "swaytools";
-  version = "0.1.2";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "tmccombs";
-    repo = "swaytools";
-    rev = version;
-    sha256 = "sha256-UoWK53B1DNmKwNLFwJW1ZEm9dwMOvQeO03+RoMl6M0Q=";
-  };
-
-  nativeBuildInputs = with python3Packages; [ setuptools ];
-
-  propagatedBuildInputs = [ slurp ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/tmccombs/swaytools";
-    description = "Collection of simple tools for sway (and i3)";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ atila ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07347ec2de57..41f291e59e91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2266,8 +2266,6 @@ with pkgs;
     wlroots = wlroots_0_18;
   };
 
-  swaytools = callPackage ../tools/wayland/swaytools { };
-
   cambrinary = python3Packages.callPackage ../applications/misc/cambrinary { };
 
   cplex = callPackage ../applications/science/math/cplex (config.cplex or { });
