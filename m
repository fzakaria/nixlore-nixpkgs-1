From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] primus: move to by-name
Date: Sat, 19 Apr 2025 03:24:26 +0000
Message-ID: <399935.patch.7e6f24fe2893@nixpkgs.nixlore.dev>
In-Reply-To: <399935@nixpkgs.nixlore.dev>
References: <399935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399935/commits/7e6f24fe2893f6f0f412ade6df08dc92c037c323
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/primus/package.nix | 46 ++++++++++++++++++++++++++++++
 pkgs/tools/X11/primus/default.nix  | 45 -----------------------------
 pkgs/top-level/all-packages.nix    |  6 ----
 3 files changed, 46 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/pr/primus/package.nix
 delete mode 100644 pkgs/tools/X11/primus/default.nix

diff --git a/pkgs/by-name/pr/primus/package.nix b/pkgs/by-name/pr/primus/package.nix
new file mode 100644
index 000000000000..cb1a886ea962
--- /dev/null
+++ b/pkgs/by-name/pr/primus/package.nix
@@ -0,0 +1,46 @@
+# For a 64bit + 32bit system the LD_LIBRARY_PATH must contain both the 32bit and 64bit primus
+# libraries. Providing a different primusrun for each architecture will not work as expected. EG:
+# Using steam under wine can involve both 32bit and 64bit process. All of which inherit the
+# same LD_LIBRARY_PATH.
+# Other distributions do the same.
+{
+  stdenv,
+  pkgsi686Linux,
+  lib,
+  primusLib,
+  writeScriptBin,
+  runtimeShell,
+  primusLib_i686 ?
+    if stdenv.hostPlatform.system == "x86_64-linux" then pkgsi686Linux.primusLib else null,
+  useNvidia ? true,
+}:
+
+let
+  # We override stdenv in case we need different ABI for libGL
+  primusLib_ = primusLib.override { inherit stdenv; };
+  primusLib_i686_ = primusLib_i686.override { stdenv = pkgsi686Linux.stdenv; };
+
+  primus = if useNvidia then primusLib_ else primusLib_.override { nvidia_x11 = null; };
+  primus_i686 =
+    if useNvidia then primusLib_i686_ else primusLib_i686_.override { nvidia_x11 = null; };
+  ldPath = lib.makeLibraryPath (
+    lib.filter (x: x != null) (
+      [
+        primus
+        primus.glvnd
+      ]
+      ++ lib.optionals (primusLib_i686 != null) [
+        primus_i686
+        primus_i686.glvnd
+      ]
+    )
+  );
+
+in
+writeScriptBin "primusrun" ''
+  #!${runtimeShell}
+  export LD_LIBRARY_PATH=${ldPath}''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
+  # https://bugs.launchpad.net/ubuntu/+source/bumblebee/+bug/1758243
+  export __GLVND_DISALLOW_PATCHING=1
+  exec "$@"
+''
diff --git a/pkgs/tools/X11/primus/default.nix b/pkgs/tools/X11/primus/default.nix
deleted file mode 100644
index 1f4964e3aa3a..000000000000
--- a/pkgs/tools/X11/primus/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-# For a 64bit + 32bit system the LD_LIBRARY_PATH must contain both the 32bit and 64bit primus
-# libraries. Providing a different primusrun for each architecture will not work as expected. EG:
-# Using steam under wine can involve both 32bit and 64bit process. All of which inherit the
-# same LD_LIBRARY_PATH.
-# Other distributions do the same.
-{
-  stdenv,
-  stdenv_i686,
-  lib,
-  primusLib,
-  writeScriptBin,
-  runtimeShell,
-  primusLib_i686 ? null,
-  useNvidia ? true,
-}:
-
-let
-  # We override stdenv in case we need different ABI for libGL
-  primusLib_ = primusLib.override { inherit stdenv; };
-  primusLib_i686_ = primusLib_i686.override { stdenv = stdenv_i686; };
-
-  primus = if useNvidia then primusLib_ else primusLib_.override { nvidia_x11 = null; };
-  primus_i686 =
-    if useNvidia then primusLib_i686_ else primusLib_i686_.override { nvidia_x11 = null; };
-  ldPath = lib.makeLibraryPath (
-    lib.filter (x: x != null) (
-      [
-        primus
-        primus.glvnd
-      ]
-      ++ lib.optionals (primusLib_i686 != null) [
-        primus_i686
-        primus_i686.glvnd
-      ]
-    )
-  );
-
-in
-writeScriptBin "primusrun" ''
-  #!${runtimeShell}
-  export LD_LIBRARY_PATH=${ldPath}''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
-  # https://bugs.launchpad.net/ubuntu/+source/bumblebee/+bug/1758243
-  export __GLVND_DISALLOW_PATCHING=1
-  exec "$@"
-''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46ddd84a8ea4..b5285681fbd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16545,12 +16545,6 @@ with pkgs;
       if stdenv.hostPlatform.system == "x86_64-linux" then pkgsi686Linux.virtualglLib else null;
   };
 
-  primus = callPackage ../tools/X11/primus {
-    stdenv_i686 = pkgsi686Linux.stdenv;
-    primusLib_i686 =
-      if stdenv.hostPlatform.system == "x86_64-linux" then pkgsi686Linux.primusLib else null;
-  };
-
   vlc-bin-universal = vlc-bin.override { variant = "universal"; };
 
   libvlc = vlc.override {
