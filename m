From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/93] libretro.mame2000: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:00 +0000
Message-ID: <357228.patch.1d0c291d0dec@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/1d0c291d0deca2ca612bbf86ea8eb2ea3f991fa9
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +-------
 .../emulators/retroarch/cores/mame2000.nix    | 27 +++++++++++++++++++
 2 files changed, 28 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/mame2000.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 5d6479aef692..ed809ceaa73d 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -171,16 +171,7 @@ lib.makeScope newScope (self: rec {
 
   mame = self.callPackage ./cores/mame.nix {  };
 
-  mame2000 = mkLibretroCore {
-    core = "mame2000";
-    makefile = "Makefile";
-    makeFlags = lib.optional (!stdenv.hostPlatform.isx86) "IS_X86=0";
-    meta = {
-      description = "Port of MAME ~2000 to libretro, compatible with MAME 0.37b5 sets";
-      # MAME license, non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  mame2000 = self.callPackage ./cores/mame2000.nix {  };
 
   mame2003 = mkLibretroCore {
     core = "mame2003";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2000.nix b/pkgs/applications/emulators/retroarch/cores/mame2000.nix
new file mode 100644
index 000000000000..f9ece98f68f5
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/mame2000.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mame2000";
+  version = "unstable-2024-11-01";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "mame2000-libretro";
+    rev = "2ec60f6e1078cf9ba173e80432cc28fd4eea200f";
+    hash = "sha256-AYZj7bvO9oc7wmEBbj6DPRzpQFHl8diIcunSSpD4Vok=";
+  };
+
+  makefile = "Makefile";
+  makeFlags = lib.optional (!stdenv.hostPlatform.isx86) "IS_X86=0";
+
+  meta = {
+    description = "Port of MAME ~2000 to libretro, compatible with MAME 0.37b5 sets";
+    homepage = "https://github.com/libretro/mame2000-libretro";
+    # MAME license, non-commercial clause
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
