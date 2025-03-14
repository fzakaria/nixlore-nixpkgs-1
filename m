From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.rtslib: rename to rtslib-fb
Date: Fri, 14 Mar 2025 16:52:10 +0000
Message-ID: <389871.patch.68c06a055ac8@nixpkgs.nixlore.dev>
In-Reply-To: <389871@nixpkgs.nixlore.dev>
References: <389871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389871/commits/68c06a055ac83cace7e733dc4815d08ddabd9696
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/iscsi/target.nix      |  4 +-
 pkgs/by-name/ta/targetcli/package.nix         |  2 +-
 .../python-modules/rtslib-fb/default.nix      | 57 +++++++++++++++++++
 .../python-modules/rtslib/default.nix         | 57 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 62 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/development/python-modules/rtslib-fb/default.nix
 delete mode 100644 pkgs/development/python-modules/rtslib/default.nix

diff --git a/nixos/modules/services/networking/iscsi/target.nix b/nixos/modules/services/networking/iscsi/target.nix
index bfc229376895..f6c0739d0622 100644
--- a/nixos/modules/services/networking/iscsi/target.nix
+++ b/nixos/modules/services/networking/iscsi/target.nix
@@ -52,8 +52,8 @@ in
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         Type = "oneshot";
-        ExecStart = "${pkgs.python3.pkgs.rtslib}/bin/targetctl restore";
-        ExecStop = "${pkgs.python3.pkgs.rtslib}/bin/targetctl clear";
+        ExecStart = "${lib.getExe pkgs.python3Packages.rtslib-fb} restore";
+        ExecStop = "${lib.getExe pkgs.python3Packages.rtslib-fb} clear";
         RemainAfterExit = "yes";
       };
     };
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
index 000000000000..e9eba892e89d
--- /dev/null
+++ b/pkgs/development/python-modules/rtslib-fb/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  hatchling,
+  hatch-vcs,
+
+  # dependencies
+  pyudev,
+}:
+
+buildPythonPackage rec {
+  pname = "rtslib-fb";
+  version = "2.2.2";
+  pyproject = true;
+
+  # TypeError: 'method' object does not support the context manager protocol
+  postPatch = ''
+    substituteInPlace rtslib/root.py \
+      --replace-fail "Path(restore_file).open" "Path(restore_file).open('r')"
+  '';
+
+  src = fetchFromGitHub {
+    owner = "open-iscsi";
+    repo = "rtslib-fb";
+    tag = "v${version}";
+    hash = "sha256-FuXO/yGZBR+QRvB5s1tE77hjnisSfjjHSCPLvGJOYdM=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    pyudev
+  ];
+
+  postInstall = ''
+    install -Dm555 scripts/targetctl -t $out/bin
+  '';
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Python object API for managing the Linux LIO kernel target";
+    mainProgram = "targetctl";
+    homepage = "https://github.com/open-iscsi/rtslib-fb";
+    changelog = "https://github.com/open-iscsi/rtslib-fb/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    mainProgram = "targetctl";
+  };
+}
diff --git a/pkgs/development/python-modules/rtslib/default.nix b/pkgs/development/python-modules/rtslib/default.nix
deleted file mode 100644
index 3ee775443e85..000000000000
--- a/pkgs/development/python-modules/rtslib/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-
-  # build-system
-  hatchling,
-  hatch-vcs,
-
-  # dependencies
-  pyudev,
-}:
-
-buildPythonPackage rec {
-  pname = "rtslib";
-  version = "2.2.2";
-  pyproject = true;
-
-  # TypeError: 'method' object does not support the context manager protocol
-  postPatch = ''
-    substituteInPlace rtslib/root.py \
-      --replace-fail "Path(restore_file).open" "Path(restore_file).open('r')"
-  '';
-
-  src = fetchFromGitHub {
-    owner = "open-iscsi";
-    repo = "${pname}-fb";
-    tag = "v${version}";
-    hash = "sha256-FuXO/yGZBR+QRvB5s1tE77hjnisSfjjHSCPLvGJOYdM=";
-  };
-
-  build-system = [
-    hatchling
-    hatch-vcs
-  ];
-
-  dependencies = [
-    pyudev
-  ];
-
-  postInstall = ''
-    install -Dm555 scripts/targetctl -t $out/bin
-  '';
-
-  # No tests
-  doCheck = false;
-
-  meta = {
-    description = "Python object API for managing the Linux LIO kernel target";
-    mainProgram = "targetctl";
-    homepage = "https://github.com/open-iscsi/rtslib-fb";
-    changelog = "https://github.com/open-iscsi/rtslib-fb/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    mainProgram = "targetctl";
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
index 22227021a161..01cbe3947a26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14696,7 +14696,7 @@ self: super: with self; {
     inherit (pkgs) libspatialindex;
   };
 
-  rtslib = callPackage ../development/python-modules/rtslib { };
+  rtslib-fb = callPackage ../development/python-modules/rtslib-fb { };
 
   rtsp-to-webrtc = callPackage ../development/python-modules/rtsp-to-webrtc { };
 
