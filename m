From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.rtslib-fb: rename from python3Packages.rtslib
Date: Fri, 14 Mar 2025 19:22:20 +0000
Message-ID: <389906.patch.5ca327ee845d@nixpkgs.nixlore.dev>
In-Reply-To: <389906@nixpkgs.nixlore.dev>
References: <389906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389906/commits/5ca327ee845de5a506ef44af3a5807781cf91785
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/targetcli/package.nix         |  2 +-
 .../python-modules/rtslib-fb/default.nix      | 42 +++++++++++++++++++
 .../python-modules/rtslib/default.nix         | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 45 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/python-modules/rtslib-fb/default.nix
 delete mode 100644 pkgs/development/python-modules/rtslib/default.nix

diff --git a/pkgs/by-name/ta/targetcli/package.nix b/pkgs/by-name/ta/targetcli/package.nix
index 9498717b22d6..de02714be0ac 100644
--- a/pkgs/by-name/ta/targetcli/package.nix
+++ b/pkgs/by-name/ta/targetcli/package.nix
@@ -27,7 +27,7 @@ python3.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3.pkgs; [
     configshell
-    rtslib
+    rtslib-fb
     pygobject3
   ];
 
diff --git a/pkgs/development/python-modules/rtslib-fb/default.nix b/pkgs/development/python-modules/rtslib-fb/default.nix
new file mode 100644
index 000000000000..1666cbf3d7b0
--- /dev/null
+++ b/pkgs/development/python-modules/rtslib-fb/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  hatchling,
+  hatch-vcs,
+  six,
+  pyudev,
+  pygobject3,
+}:
+
+buildPythonPackage rec {
+  pname = "rtslib-fb";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "open-iscsi";
+    repo = "rtslib-fb";
+    tag = "v${version}";
+    hash = "sha256-lBYckQlnvIQ6lSENctYsMhzULi1MJAVUyF06Ul56LzA=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    six
+    pyudev
+    pygobject3
+  ];
+
+  meta = with lib; {
+    description = "Python object API for managing the Linux LIO kernel target";
+    mainProgram = "targetctl";
+    homepage = "https://github.com/open-iscsi/rtslib-fb";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/rtslib/default.nix b/pkgs/development/python-modules/rtslib/default.nix
deleted file mode 100644
index 814e7515b543..000000000000
--- a/pkgs/development/python-modules/rtslib/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  hatchling,
-  hatch-vcs,
-  six,
-  pyudev,
-  pygobject3,
-}:
-
-buildPythonPackage rec {
-  pname = "rtslib";
-  version = "2.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "open-iscsi";
-    repo = "${pname}-fb";
-    tag = "v${version}";
-    hash = "sha256-lBYckQlnvIQ6lSENctYsMhzULi1MJAVUyF06Ul56LzA=";
-  };
-
-  build-system = [
-    hatchling
-    hatch-vcs
-  ];
-
-  dependencies = [
-    six
-    pyudev
-    pygobject3
-  ];
-
-  meta = with lib; {
-    description = "Python object API for managing the Linux LIO kernel target";
-    mainProgram = "targetctl";
-    homepage = "https://github.com/open-iscsi/rtslib-fb";
-    license = licenses.asl20;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ae5fdce752b2..1bb761ce2f3d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -647,6 +647,7 @@ mapAliases ({
   ronin = throw "ronin has been removed because it was unmaintained since 2018"; # added 2024-08-21
   ROPGadget = ropgadget; # added 2021-07-06
   rotate-backups = throw "rotate-backups was removed in favor of the top-level rotate-backups"; # added 2021-07-01
+  rtslib = rtslib-fb; # added 2025-03-14
   ruamel_base = ruamel-base; # added 2021-11-01
   ruamel_yaml = ruamel-yaml; # added 2021-11-01
   ruamel_yaml_clib = ruamel-yaml-clib; # added 2021-11-01
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3772f9bda112..a39d711cd8eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14694,7 +14694,7 @@ self: super: with self; {
     inherit (pkgs) libspatialindex;
   };
 
-  rtslib = callPackage ../development/python-modules/rtslib { };
+  rtslib-fb = callPackage ../development/python-modules/rtslib-fb { };
 
   rtsp-to-webrtc = callPackage ../development/python-modules/rtsp-to-webrtc { };
 
