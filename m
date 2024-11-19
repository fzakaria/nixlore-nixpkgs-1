From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/93] libretro.mame2015: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:04 +0000
Message-ID: <357228.patch.45e8e2e77977@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/45e8e2e77977f57617a1a510fc821e27fd310127
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 16 +---
 .../emulators/retroarch/cores/mame2015.nix    | 32 ++++++++
 .../emulators/retroarch/cores/mame2016.nix    | 33 +++++++++
 .../cores/patches/mame2015-python311.patch    | 61 +++++++++++++++
 .../cores/patches/mame2016-python311.patch    | 74 +++++++++++++++++++
 .../patches/mame2015-python311.patch          | 61 ---------------
 .../patches/mame2016-python311.patch          | 74 -------------------
 7 files changed, 201 insertions(+), 150 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/mame2015.nix
 create mode 100644 pkgs/applications/emulators/retroarch/cores/mame2016.nix
 create mode 100644 pkgs/applications/emulators/retroarch/cores/patches/mame2015-python311.patch
 create mode 100644 pkgs/applications/emulators/retroarch/cores/patches/mame2016-python311.patch
 delete mode 100644 pkgs/applications/emulators/retroarch/patches/mame2015-python311.patch
 delete mode 100644 pkgs/applications/emulators/retroarch/patches/mame2016-python311.patch

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index b2663cd42d39..640aaaa44aa5 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -179,21 +179,7 @@ lib.makeScope newScope (self: rec {
 
   mame2010 = self.callPackage ./cores/mame2010.nix {  };
 
-  mame2015 = mkLibretroCore {
-    core = "mame2015";
-    patches = [ ./patches/mame2015-python311.patch ];
-    makeFlags = [ "PYTHON=python3" ];
-    extraNativeBuildInputs = [ python3 ];
-    extraBuildInputs = [ alsa-lib ];
-    makefile = "Makefile";
-    # Build failures when this is set to a bigger number
-    NIX_BUILD_CORES = 8;
-    meta = {
-      description = "Port of MAME ~2015 to libretro, compatible with MAME 0.160 sets";
-      # MAME license, non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  mame2015 = self.callPackage ./cores/mame2015.nix {  };
 
   mame2016 = mkLibretroCore {
     core = "mame2016";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2015.nix b/pkgs/applications/emulators/retroarch/cores/mame2015.nix
new file mode 100644
index 000000000000..797c7f80e0a3
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/mame2015.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  alsa-lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  python3,
+}:
+mkLibretroCore {
+  core = "mame2015";
+  version = "unstable-2023-11-01";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "mame2015-libretro";
+    rev = "316cd06349f2b34b4719f04f7c0d07569a74c764";
+    hash = "sha256-CBN04Jf26SIk8mKWlui5spQGokBvgFUCvFiC8NoBGw0=";
+  };
+
+  patches = [ ./patches/mame2015-python311.patch ];
+  makeFlags = [ "PYTHON=python3" ];
+  extraNativeBuildInputs = [ python3 ];
+  extraBuildInputs = [ alsa-lib ];
+  makefile = "Makefile";
+  # Build failures when this is set to a bigger number
+  NIX_BUILD_CORES = 8;
+  meta = {
+    description = "Port of MAME ~2015 to libretro, compatible with MAME 0.160 sets";
+    homepage = "https://github.com/libretro/mame2015-libretro";
+    # MAME license, non-commercial clause
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2016.nix b/pkgs/applications/emulators/retroarch/cores/mame2016.nix
new file mode 100644
index 000000000000..fb3d61964344
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/mame2016.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  alsa-lib,
+  fetchfromgithub,
+  mklibretrocore,
+  python3,
+}:
+mklibretrocore {
+  core = "mame2016";
+  version = "unstable-2024-04-06";
+
+        "src": {
+            "owner": "libretro",
+            "repo": "mame2016-libretro",
+            "rev": "01058613a0109424c4e7211e49ed83ac950d3993",
+            "hash": "sha256-IsM7f/zlzvomVOYlinJVqZllUhDfy4NNTeTPtNmdVak="
+        },
+
+  patches = [ ./patches/mame2015-python311.patch ];
+  makeflags = [ "python=python3" ];
+  extranativebuildinputs = [ python3 ];
+  extrabuildinputs = [ alsa-lib ];
+  makefile = "makefile";
+  # build failures when this is set to a bigger number
+  nix_build_cores = 8;
+
+  meta = {
+    description = "port of mame ~2015 to libretro, compatible with mame 0.160 sets";
+    homepage = "https://github.com/libretro/mame2015-libretro";
+    # mame license, non-commercial clause
+    license = lib.licenses.unfreeredistributable;
+  };
+}
diff --git a/pkgs/applications/emulators/retroarch/cores/patches/mame2015-python311.patch b/pkgs/applications/emulators/retroarch/cores/patches/mame2015-python311.patch
new file mode 100644
index 000000000000..5827ba141506
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/patches/mame2015-python311.patch
@@ -0,0 +1,61 @@
+diff --git a/src/emu/cpu/m6502/m6502make.py b/src/emu/cpu/m6502/m6502make.py
+index da29fc722a..3de641dd69 100755
+--- a/src/emu/cpu/m6502/m6502make.py
++++ b/src/emu/cpu/m6502/m6502make.py
+@@ -16,7 +16,7 @@ def load_opcodes(fname):
+     opcodes = []
+     logging.info("load_opcodes: %s", fname)
+     try:
+-        f = open(fname, "rU")
++        f = open(fname, "r")
+     except Exception:
+         err = sys.exc_info()[1]
+         logging.error("cannot read opcodes file %s [%s]", fname, err)
+@@ -39,7 +39,7 @@ def load_disp(fname):
+     logging.info("load_disp: %s", fname)
+     states = []
+     try:
+-        f = open(fname, "rU")
++        f = open(fname, "r")
+     except Exception:
+         err = sys.exc_info()[1]
+         logging.error("cannot read display file %s [%s]", fname, err)
+diff --git a/src/emu/cpu/m6809/m6809make.py b/src/emu/cpu/m6809/m6809make.py
+index c3d5b0f66e..79f6f90cdd 100644
+--- a/src/emu/cpu/m6809/m6809make.py
++++ b/src/emu/cpu/m6809/m6809make.py
+@@ -14,7 +14,7 @@ def load_file(fname, lines):
+ 	if path != "":
+ 		path += '/'
+ 	try:
+-		f = open(fname, "rU")
++		f = open(fname, "r")
+ 	except Exception:
+ 		err = sys.exc_info()[1]
+ 		sys.stderr.write("Cannot read opcodes file %s [%s]\n" % (fname, err))
+diff --git a/src/emu/cpu/mcs96/mcs96make.py b/src/emu/cpu/mcs96/mcs96make.py
+index ec5ec37a78..7ab806a653 100644
+--- a/src/emu/cpu/mcs96/mcs96make.py
++++ b/src/emu/cpu/mcs96/mcs96make.py
+@@ -71,7 +71,7 @@ def __init__(self, fname, is_196):
+         self.ea = {}
+         self.macros = {}
+         try:
+-            f = open(fname, "rU")
++            f = open(fname, "r")
+         except Exception:
+             err = sys.exc_info()[1]
+             sys.stderr.write("Cannot read opcodes file %s [%s]\n" % (fname, err))
+diff --git a/src/emu/cpu/tms57002/tmsmake.py b/src/emu/cpu/tms57002/tmsmake.py
+index 62092097d9..78f9fe43cd 100755
+--- a/src/emu/cpu/tms57002/tmsmake.py
++++ b/src/emu/cpu/tms57002/tmsmake.py
+@@ -326,7 +326,7 @@ def ins_cmp_dasm(a, b):
+ def LoadLst(filename):
+     instructions = []
+     ins = None
+-    for n, line in enumerate(open(filename, "rU")):
++    for n, line in enumerate(open(filename, "r")):
+         line = line.rstrip()
+         if not line and ins:
+             # new lines separate intructions
diff --git a/pkgs/applications/emulators/retroarch/cores/patches/mame2016-python311.patch b/pkgs/applications/emulators/retroarch/cores/patches/mame2016-python311.patch
new file mode 100644
index 000000000000..6647e445a08d
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/patches/mame2016-python311.patch
@@ -0,0 +1,74 @@
+diff --git a/scripts/build/verinfo.py b/scripts/build/verinfo.py
+index a73d8ad268..82a80c0984 100644
+--- a/scripts/build/verinfo.py
++++ b/scripts/build/verinfo.py
+@@ -63,7 +63,7 @@ def extract_version(input):
+ build, outfmt, srcfile, dstfile = parse_args()
+ 
+ try:
+-    fp = open(srcfile, 'rU')
++    fp = open(srcfile, 'r')
+ except IOError:
+     sys.stderr.write("Unable to open source file '%s'\n" % srcfile)
+     sys.exit(1)
+diff --git a/src/devices/cpu/m6502/m6502make.py b/src/devices/cpu/m6502/m6502make.py
+index 8bcd85f8e2..557b175966 100755
+--- a/src/devices/cpu/m6502/m6502make.py
++++ b/src/devices/cpu/m6502/m6502make.py
+@@ -18,7 +18,7 @@ def load_opcodes(fname):
+     opcodes = []
+     logging.info("load_opcodes: %s", fname)
+     try:
+-        f = open(fname, "rU")
++        f = open(fname, "r")
+     except Exception:
+         err = sys.exc_info()[1]
+         logging.error("cannot read opcodes file %s [%s]", fname, err)
+@@ -41,7 +41,7 @@ def load_disp(fname):
+     logging.info("load_disp: %s", fname)
+     states = []
+     try:
+-        f = open(fname, "rU")
++        f = open(fname, "r")
+     except Exception:
+         err = sys.exc_info()[1]
+         logging.error("cannot read display file %s [%s]", fname, err)
+diff --git a/src/devices/cpu/m6809/m6809make.py b/src/devices/cpu/m6809/m6809make.py
+index 8838b96019..e1ea25db06 100644
+--- a/src/devices/cpu/m6809/m6809make.py
++++ b/src/devices/cpu/m6809/m6809make.py
+@@ -16,7 +16,7 @@ def load_file(fname, lines):
+ 	if path != "":
+ 		path += '/'
+ 	try:
+-		f = open(fname, "rU")
++		f = open(fname, "r")
+ 	except Exception:
+ 		err = sys.exc_info()[1]
+ 		sys.stderr.write("Cannot read opcodes file %s [%s]\n" % (fname, err))
+diff --git a/src/devices/cpu/mcs96/mcs96make.py b/src/devices/cpu/mcs96/mcs96make.py
+index b4844942e3..207208d2b6 100644
+--- a/src/devices/cpu/mcs96/mcs96make.py
++++ b/src/devices/cpu/mcs96/mcs96make.py
+@@ -73,7 +73,7 @@ def __init__(self, fname, is_196):
+         self.ea = {}
+         self.macros = {}
+         try:
+-            f = open(fname, "rU")
++            f = open(fname, "r")
+         except Exception:
+             err = sys.exc_info()[1]
+             sys.stderr.write("Cannot read opcodes file %s [%s]\n" % (fname, err))
+diff --git a/src/devices/cpu/tms57002/tmsmake.py b/src/devices/cpu/tms57002/tmsmake.py
+index e2e12b5a4b..942ec09537 100755
+--- a/src/devices/cpu/tms57002/tmsmake.py
++++ b/src/devices/cpu/tms57002/tmsmake.py
+@@ -323,7 +323,7 @@ def AddInfo(self, line):
+ def LoadLst(filename):
+     instructions = []
+     ins = None
+-    for n, line in enumerate(open(filename, "rU")):
++    for n, line in enumerate(open(filename, "r")):
+         line = line.rstrip()
+         if not line and ins:
+             # new lines separate intructions
diff --git a/pkgs/applications/emulators/retroarch/patches/mame2015-python311.patch b/pkgs/applications/emulators/retroarch/patches/mame2015-python311.patch
deleted file mode 100644
index 5827ba141506..000000000000
--- a/pkgs/applications/emulators/retroarch/patches/mame2015-python311.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-diff --git a/src/emu/cpu/m6502/m6502make.py b/src/emu/cpu/m6502/m6502make.py
-index da29fc722a..3de641dd69 100755
---- a/src/emu/cpu/m6502/m6502make.py
-+++ b/src/emu/cpu/m6502/m6502make.py
-@@ -16,7 +16,7 @@ def load_opcodes(fname):
-     opcodes = []
-     logging.info("load_opcodes: %s", fname)
-     try:
--        f = open(fname, "rU")
-+        f = open(fname, "r")
-     except Exception:
-         err = sys.exc_info()[1]
-         logging.error("cannot read opcodes file %s [%s]", fname, err)
-@@ -39,7 +39,7 @@ def load_disp(fname):
-     logging.info("load_disp: %s", fname)
-     states = []
-     try:
--        f = open(fname, "rU")
-+        f = open(fname, "r")
-     except Exception:
-         err = sys.exc_info()[1]
-         logging.error("cannot read display file %s [%s]", fname, err)
-diff --git a/src/emu/cpu/m6809/m6809make.py b/src/emu/cpu/m6809/m6809make.py
-index c3d5b0f66e..79f6f90cdd 100644
---- a/src/emu/cpu/m6809/m6809make.py
-+++ b/src/emu/cpu/m6809/m6809make.py
-@@ -14,7 +14,7 @@ def load_file(fname, lines):
- 	if path != "":
- 		path += '/'
- 	try:
--		f = open(fname, "rU")
-+		f = open(fname, "r")
- 	except Exception:
- 		err = sys.exc_info()[1]
- 		sys.stderr.write("Cannot read opcodes file %s [%s]\n" % (fname, err))
-diff --git a/src/emu/cpu/mcs96/mcs96make.py b/src/emu/cpu/mcs96/mcs96make.py
-index ec5ec37a78..7ab806a653 100644
---- a/src/emu/cpu/mcs96/mcs96make.py
-+++ b/src/emu/cpu/mcs96/mcs96make.py
-@@ -71,7 +71,7 @@ def __init__(self, fname, is_196):
-         self.ea = {}
-         self.macros = {}
-         try:
--            f = open(fname, "rU")
-+            f = open(fname, "r")
-         except Exception:
-             err = sys.exc_info()[1]
-             sys.stderr.write("Cannot read opcodes file %s [%s]\n" % (fname, err))
-diff --git a/src/emu/cpu/tms57002/tmsmake.py b/src/emu/cpu/tms57002/tmsmake.py
-index 62092097d9..78f9fe43cd 100755
---- a/src/emu/cpu/tms57002/tmsmake.py
-+++ b/src/emu/cpu/tms57002/tmsmake.py
-@@ -326,7 +326,7 @@ def ins_cmp_dasm(a, b):
- def LoadLst(filename):
-     instructions = []
-     ins = None
--    for n, line in enumerate(open(filename, "rU")):
-+    for n, line in enumerate(open(filename, "r")):
-         line = line.rstrip()
-         if not line and ins:
-             # new lines separate intructions
diff --git a/pkgs/applications/emulators/retroarch/patches/mame2016-python311.patch b/pkgs/applications/emulators/retroarch/patches/mame2016-python311.patch
deleted file mode 100644
index 6647e445a08d..000000000000
--- a/pkgs/applications/emulators/retroarch/patches/mame2016-python311.patch
+++ /dev/null
@@ -1,74 +0,0 @@
-diff --git a/scripts/build/verinfo.py b/scripts/build/verinfo.py
-index a73d8ad268..82a80c0984 100644
---- a/scripts/build/verinfo.py
-+++ b/scripts/build/verinfo.py
-@@ -63,7 +63,7 @@ def extract_version(input):
- build, outfmt, srcfile, dstfile = parse_args()
- 
- try:
--    fp = open(srcfile, 'rU')
-+    fp = open(srcfile, 'r')
- except IOError:
-     sys.stderr.write("Unable to open source file '%s'\n" % srcfile)
-     sys.exit(1)
-diff --git a/src/devices/cpu/m6502/m6502make.py b/src/devices/cpu/m6502/m6502make.py
-index 8bcd85f8e2..557b175966 100755
---- a/src/devices/cpu/m6502/m6502make.py
-+++ b/src/devices/cpu/m6502/m6502make.py
-@@ -18,7 +18,7 @@ def load_opcodes(fname):
-     opcodes = []
-     logging.info("load_opcodes: %s", fname)
-     try:
--        f = open(fname, "rU")
-+        f = open(fname, "r")
-     except Exception:
-         err = sys.exc_info()[1]
-         logging.error("cannot read opcodes file %s [%s]", fname, err)
-@@ -41,7 +41,7 @@ def load_disp(fname):
-     logging.info("load_disp: %s", fname)
-     states = []
-     try:
--        f = open(fname, "rU")
-+        f = open(fname, "r")
-     except Exception:
-         err = sys.exc_info()[1]
-         logging.error("cannot read display file %s [%s]", fname, err)
-diff --git a/src/devices/cpu/m6809/m6809make.py b/src/devices/cpu/m6809/m6809make.py
-index 8838b96019..e1ea25db06 100644
---- a/src/devices/cpu/m6809/m6809make.py
-+++ b/src/devices/cpu/m6809/m6809make.py
-@@ -16,7 +16,7 @@ def load_file(fname, lines):
- 	if path != "":
- 		path += '/'
- 	try:
--		f = open(fname, "rU")
-+		f = open(fname, "r")
- 	except Exception:
- 		err = sys.exc_info()[1]
- 		sys.stderr.write("Cannot read opcodes file %s [%s]\n" % (fname, err))
-diff --git a/src/devices/cpu/mcs96/mcs96make.py b/src/devices/cpu/mcs96/mcs96make.py
-index b4844942e3..207208d2b6 100644
---- a/src/devices/cpu/mcs96/mcs96make.py
-+++ b/src/devices/cpu/mcs96/mcs96make.py
-@@ -73,7 +73,7 @@ def __init__(self, fname, is_196):
-         self.ea = {}
-         self.macros = {}
-         try:
--            f = open(fname, "rU")
-+            f = open(fname, "r")
-         except Exception:
-             err = sys.exc_info()[1]
-             sys.stderr.write("Cannot read opcodes file %s [%s]\n" % (fname, err))
-diff --git a/src/devices/cpu/tms57002/tmsmake.py b/src/devices/cpu/tms57002/tmsmake.py
-index e2e12b5a4b..942ec09537 100755
---- a/src/devices/cpu/tms57002/tmsmake.py
-+++ b/src/devices/cpu/tms57002/tmsmake.py
-@@ -323,7 +323,7 @@ def AddInfo(self, line):
- def LoadLst(filename):
-     instructions = []
-     ins = None
--    for n, line in enumerate(open(filename, "rU")):
-+    for n, line in enumerate(open(filename, "r")):
-         line = line.rstrip()
-         if not line and ins:
-             # new lines separate intructions
