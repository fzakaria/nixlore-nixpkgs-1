From: "tljuniper" <48209000+tljuniper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bmap-tools: Replace with bmaptool
Date: Mon, 05 Aug 2024 08:59:53 +0000
Message-ID: <332434.patch.252b66e18754@nixpkgs.nixlore.dev>
In-Reply-To: <332434@nixpkgs.nixlore.dev>
References: <332434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332434/commits/252b66e1875476f6ce3eea413511f435f87a5abb
X-GitHub-Login: tljuniper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bmap-tools (https://github.com/intel/bmap-tools) has been archived in
April 2024 and marked as moved to yoctoproject/bmaptool
(https://github.com/yoctoproject/bmaptool).

This renames the file (while migrating to all-packages) and adds an alias.
---
 pkgs/by-name/bm/bmaptool/package.nix   | 27 ++++++++++++++++++++++++++
 pkgs/tools/misc/bmap-tools/default.nix | 27 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 pkgs/top-level/all-packages.nix        |  2 --
 4 files changed, 28 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/bm/bmaptool/package.nix
 delete mode 100644 pkgs/tools/misc/bmap-tools/default.nix

diff --git a/pkgs/by-name/bm/bmaptool/package.nix b/pkgs/by-name/bm/bmaptool/package.nix
new file mode 100644
index 000000000000..2413baa37e80
--- /dev/null
+++ b/pkgs/by-name/bm/bmaptool/package.nix
@@ -0,0 +1,27 @@
+{ lib, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "bmaptool";
+  version = "3.6";
+
+  src = fetchFromGitHub {
+    owner = "yoctoproject";
+    repo = "bmaptool";
+    rev = "v${version}";
+    sha256 = "01xzrv5nvd2nvj91lz4x9s91y9825j9pj96z0ap6yvy3w2dgvkkl";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ six ];
+
+  # tests fail only on hydra.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "BMAP Tools";
+    homepage = "https://github.com/yoctoproject/bmaptool";
+    license = licenses.gpl2Only;
+    maintainers = [ maintainers.dezgeg ];
+    platforms = platforms.linux;
+    mainProgram = "bmaptool";
+  };
+}
diff --git a/pkgs/tools/misc/bmap-tools/default.nix b/pkgs/tools/misc/bmap-tools/default.nix
deleted file mode 100644
index 2f36c452fcb1..000000000000
--- a/pkgs/tools/misc/bmap-tools/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, fetchFromGitHub, python3Packages }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "bmap-tools";
-  version = "3.6";
-
-  src = fetchFromGitHub {
-    owner = "intel";
-    repo = "bmap-tools";
-    rev = "v${version}";
-    sha256 = "01xzrv5nvd2nvj91lz4x9s91y9825j9pj96z0ap6yvy3w2dgvkkl";
-  };
-
-  propagatedBuildInputs = with python3Packages; [ six ];
-
-  # tests fail only on hydra.
-  doCheck = false;
-
-  meta = with lib; {
-    description = "bmap-related tools";
-    homepage = "https://github.com/intel/bmap-tools";
-    license = licenses.gpl2Only;
-    maintainers = [ maintainers.dezgeg ];
-    platforms = platforms.linux;
-    mainProgram = "bmaptool";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4382e04395fe..719ed27be2d8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -170,6 +170,7 @@ mapAliases ({
       (lib.optionalAttrs (args ? name) { pname = "blender-" + args.name; }); # Added 2023-10-30
   blockbench-electron = blockbench; # Added 2024-03-16
   bluezFull = throw "'bluezFull' has been renamed to/replaced by 'bluez'"; # Converted to throw 2023-09-10
+  bmap-tools = bmaptool; # Added 2024-08-05
   bookletimposer = throw "bookletimposer has been removed from nixpkgs; upstream unmaintained and broke with pypdf3"; # Added 2024-01-01
   boost168 = throw "boost168 has been deprecated in favor of the latest version"; # Added 2023-06-08
   boost169 = throw "boost169 has been deprecated in favor of the latest version"; # Added 2023-06-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d08ebeca01e..6b1c3fc7b9aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3452,8 +3452,6 @@ with pkgs;
 
   blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
 
-  bmap-tools = callPackage ../tools/misc/bmap-tools { };
-
   bolliedelayxt-lv2 = callPackage ../applications/audio/bolliedelayxt.lv2 { };
 
   bonnmotion = callPackage ../development/tools/misc/bonnmotion { };
