From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/93] libretro.snes9x2005{,-plus}: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:35 +0000
Message-ID: <357228.patch.933b4db84b5a@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/933b4db84b5af171819d9df6f3b68863fa5b7a80
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 22 ++--------------
 .../emulators/retroarch/cores/snes9x2005.nix  | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/snes9x2005.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index dbd48ba6c229..94e992b46776 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -242,27 +242,9 @@ lib.makeScope newScope (self: rec {
 
   snes9x2002 = self.callPackage ./cores/snes9x2002.nix {  };
 
-  snes9x2005 = mkLibretroCore {
-    core = "snes9x2005";
-    makefile = "Makefile";
-    meta = {
-      description = "Optimized port/rewrite of SNES9x 1.43 to Libretro";
-      # Non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  snes9x2005 = self.callPackage ./cores/snes9x2005.nix {  };
 
-  snes9x2005-plus = mkLibretroCore {
-    core = "snes9x2005-plus";
-    repo = "snes9x2005";
-    makefile = "Makefile";
-    makeFlags = [ "USE_BLARGG_APU=1" ];
-    meta = {
-      description = "Optimized port/rewrite of SNES9x 1.43 to Libretro, with Blargg's APU";
-      # Non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  snes9x2005-plus = self.snes9x2005.override { withBlarggAPU = true; };
 
   snes9x2010 = mkLibretroCore {
     core = "snes9x2010";
diff --git a/pkgs/applications/emulators/retroarch/cores/snes9x2005.nix b/pkgs/applications/emulators/retroarch/cores/snes9x2005.nix
new file mode 100644
index 000000000000..f823a0fab39a
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/snes9x2005.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  withBlarggAPU ? false,
+}:
+mkLibretroCore {
+  core = "snes9x2005" + lib.optionalString withBlarggAPU "-plus";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "snes9x2005";
+    rev = "74d871db9b4dba6dbe6c5ecebc88cbf255be5349";
+    hash = "sha256-YlRMjSEo9sdLVRzWGSJlnBeqg6wUhZi8l3ffzUaKQIQ=";
+  };
+
+  makefile = "Makefile";
+  makeFlags = lib.optionals withBlarggAPU [ "USE_BLARGG_APU=1" ];
+
+  meta = {
+    description = "Optimized port/rewrite of SNES9x 1.43 to Libretro";
+    homepage = "https://github.com/libretro/snes9x2005";
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
