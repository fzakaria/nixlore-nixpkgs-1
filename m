From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] godot3: 3.5.2 -> 3.6
Date: Fri, 28 Feb 2025 17:01:41 +0000
Message-ID: <385844.patch.6159c28f79e4@nixpkgs.nixlore.dev>
In-Reply-To: <385844@nixpkgs.nixlore.dev>
References: <385844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385844/commits/6159c28f79e406ccf5b5c1e3befe2ad008680b40
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/3/default.nix    |  8 +++----
 .../hardcodeGlueVersion_3.5.2.patch           | 22 -------------------
 .../hardcodeGlueVersion_3.6.patch             | 22 +++++++++++++++++++
 3 files changed, 26 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.5.2.patch
 create mode 100644 pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.6.patch

diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index e32088bf34ad..c44fb7c9033c 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -28,14 +28,14 @@
 
 stdenv.mkDerivation (self: {
   pname = "godot3";
-  version = "3.5.2";
+  version = "3.6";
   godotBuildDescription = "X11 tools";
 
   src = fetchFromGitHub {
     owner = "godotengine";
     repo = "godot";
     rev = "${self.version}-stable";
-    sha256 = "sha256-C+1J5N0ETL1qKust+2xP9uB4x9NwrMqIm8aFAivVYQw=";
+    sha256 = "sha256-4WQYO1BBDK9+eyblpI8qRgbBG4+qPRVZMjeAFAtot+0=";
   };
 
   nativeBuildInputs = [
@@ -84,7 +84,7 @@ stdenv.mkDerivation (self: {
   shouldBuildTools = true;
   godotBuildTarget = "release_debug";
 
-  shouldUseLinkTimeOptimization = self.godotBuildTarget == "release";
+  lto = if self.godotBuildTarget == "release" then "full" else "none";
 
   sconsFlags = [
     "arch=${stdenv.hostPlatform.linuxArch}"
@@ -92,7 +92,7 @@ stdenv.mkDerivation (self: {
     "tools=${lib.boolToString self.shouldBuildTools}"
     "target=${self.godotBuildTarget}"
     "bits=${toString stdenv.hostPlatform.parsed.cpu.bits}"
-    "use_lto=${lib.boolToString self.shouldUseLinkTimeOptimization}"
+    "lto=${self.lto}"
   ];
 
   shouldWrapBinary = self.shouldBuildTools;
diff --git a/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.5.2.patch b/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.5.2.patch
deleted file mode 100644
index d8a3460126d0..000000000000
--- a/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.5.2.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/modules/mono/build_scripts/gen_cs_glue_version.py b/modules/mono/build_scripts/gen_cs_glue_version.py
-index 98bbb4d9be..5189f2551b 100644
---- a/modules/mono/build_scripts/gen_cs_glue_version.py
-+++ b/modules/mono/build_scripts/gen_cs_glue_version.py
-@@ -1,16 +1,5 @@
- def generate_header(solution_dir, version_header_dst):
--    import os
--
--    latest_mtime = 0
--    for root, dirs, files in os.walk(solution_dir, topdown=True):
--        dirs[:] = [d for d in dirs if d not in ["Generated"]]  # Ignored generated files
--        files = [f for f in files if f.endswith(".cs")]
--        for file in files:
--            filepath = os.path.join(root, file)
--            mtime = os.path.getmtime(filepath)
--            latest_mtime = mtime if mtime > latest_mtime else latest_mtime
--
--    glue_version = int(latest_mtime)  # The latest modified time will do for now
-+    glue_version = 1678112021
- 
-     with open(version_header_dst, "w") as version_header:
-         version_header.write("/* THIS FILE IS GENERATED DO NOT EDIT */\n")
diff --git a/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.6.patch b/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.6.patch
new file mode 100644
index 000000000000..02adebb37147
--- /dev/null
+++ b/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.6.patch
@@ -0,0 +1,22 @@
+diff --git a/modules/mono/build_scripts/gen_cs_glue_version.py b/modules/mono/build_scripts/gen_cs_glue_version.py
+index 98bbb4d9be..5189f2551b 100644
+--- a/modules/mono/build_scripts/gen_cs_glue_version.py
++++ b/modules/mono/build_scripts/gen_cs_glue_version.py
+@@ -1,16 +1,5 @@
+ def generate_header(solution_dir, version_header_dst):
+-    import os
+-
+-    latest_mtime = 0
+-    for root, dirs, files in os.walk(solution_dir, topdown=True):
+-        dirs[:] = [d for d in dirs if d not in ["Generated"]]  # Ignored generated files
+-        files = [f for f in files if f.endswith(".cs")]
+-        for file in files:
+-            filepath = os.path.join(root, file)
+-            mtime = os.path.getmtime(filepath)
+-            latest_mtime = mtime if mtime > latest_mtime else latest_mtime
+-
+-    glue_version = int(latest_mtime)  # The latest modified time will do for now
++    glue_version = 1725828088
+ 
+     with open(version_header_dst, "w") as version_header:
+         version_header.write("/* THIS FILE IS GENERATED DO NOT EDIT */\n")
