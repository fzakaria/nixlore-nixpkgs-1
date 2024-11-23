From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] kodi-retroarch-advanced-launchers: move to pkgs/by-name, format with nixfmt-rfc-style
Date: Sat, 23 Nov 2024 11:44:50 +0000
Message-ID: <358405.patch.b65ca14edeb3@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405/commits/b65ca14edeb3375f2ed97b3217c5952d71b161da
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../retroarch/kodi-advanced-launchers.nix     | 36 ----------------
 .../package.nix                               | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 --
 3 files changed, 43 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/emulators/retroarch/kodi-advanced-launchers.nix
 create mode 100644 pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix

diff --git a/pkgs/applications/emulators/retroarch/kodi-advanced-launchers.nix b/pkgs/applications/emulators/retroarch/kodi-advanced-launchers.nix
deleted file mode 100644
index 9d83c46396c3..000000000000
--- a/pkgs/applications/emulators/retroarch/kodi-advanced-launchers.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ stdenv, pkgs, lib, runtimeShell, cores ? [ ] }:
-
-let
-
-  script = exec: ''
-    #!${runtimeShell}
-    nohup sh -c "pkill -SIGTSTP kodi" &
-    # https://forum.kodi.tv/showthread.php?tid=185074&pid=1622750#pid1622750
-    nohup sh -c "sleep 10 && ${exec} '$@' -f;pkill -SIGCONT kodi"
-  '';
-  scriptSh = exec: pkgs.writeScript ("kodi-"+exec.name) (script exec.path);
-  execs = map (core: rec { name = core.core; path = core+"/bin/retroarch-"+name;}) cores;
-
-in
-
-stdenv.mkDerivation {
-  pname = "kodi-retroarch-advanced-launchers";
-  version = "0.2";
-
-  dontBuild = true;
-
-  buildCommand = ''
-    mkdir -p $out/bin
-    ${lib.concatMapStrings (exec: "ln -s ${scriptSh exec} $out/bin/kodi-${exec.name};") execs}
-  '';
-
-  meta = {
-    description = "Kodi retroarch advanced launchers";
-    longDescription = ''
-      These retroarch launchers are intended to be used with
-      advanced (emulation) launcher for Kodi since device input is
-      otherwise caught by both Kodi and the retroarch process.
-    '';
-    license = lib.licenses.gpl3;
-  };
-}
diff --git a/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix b/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix
new file mode 100644
index 000000000000..25046e03b9e7
--- /dev/null
+++ b/pkgs/by-name/ko/kodi-retroarch-advanced-launchers/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  pkgs,
+  lib,
+  runtimeShell,
+  cores ? [ ],
+}:
+
+let
+  script = exec: ''
+    #!${runtimeShell}
+    nohup sh -c "pkill -SIGTSTP kodi" &
+    # https://forum.kodi.tv/showthread.php?tid=185074&pid=1622750#pid1622750
+    nohup sh -c "sleep 10 && ${exec} '$@' -f;pkill -SIGCONT kodi"
+  '';
+  scriptSh = exec: pkgs.writeScript ("kodi-" + exec.name) (script exec.path);
+  execs = map (core: rec {
+    name = core.core;
+    path = core + "/bin/retroarch-" + name;
+  }) cores;
+in
+
+stdenv.mkDerivation {
+  pname = "kodi-retroarch-advanced-launchers";
+  version = "0.2";
+
+  dontBuild = true;
+
+  buildCommand = ''
+    mkdir -p $out/bin
+    ${lib.concatMapStrings (exec: "ln -s ${scriptSh exec} $out/bin/kodi-${exec.name};") execs}
+  '';
+
+  meta = {
+    description = "Kodi retroarch advanced launchers";
+    longDescription = ''
+      These retroarch launchers are intended to be used with
+      advanced (emulation) launcher for Kodi since device input is
+      otherwise caught by both Kodi and the retroarch process.
+    '';
+    license = lib.licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 509453bdf9a1..a9e2dacb6ae1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1478,9 +1478,6 @@ with pkgs;
 
   libretro = recurseIntoAttrs (callPackage ../applications/emulators/retroarch/cores.nix { });
 
-  kodi-retroarch-advanced-launchers =
-    callPackage ../applications/emulators/retroarch/kodi-advanced-launchers.nix { };
-
   # Aliases kept here because they are easier to use
   x16-emulator = x16.emulator;
   x16-rom = x16.rom;
