From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/93] libretro.atari800: unstable-2024-10-01 -> 0-unstable-2024-10-31, move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:20 +0000
Message-ID: <357228.patch.654cf1989a19@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/654cf1989a19c97e2225fd04de6ccee440ecb077
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +-------
 .../emulators/retroarch/cores/atari800.nix    | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/atari800.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index b113dbd9f666..fc9922ca23d3 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -83,18 +83,9 @@ lib.makeScope newScope (self: rec {
     }@args:
     self.callPackage ./mkLibretroCore.nix ({
       inherit core repo src version;
-      retroarch = self.retroarchBare;
     } // args);
 
-  atari800 = mkLibretroCore {
-    core = "atari800";
-    makefile = "Makefile";
-    makeFlags = [ "GIT_VERSION=" ];
-    meta = {
-      description = "Port of Atari800 to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  atari800 = self.callPackage ./cores/atari800.nix { };
 
   beetle-gba = mkLibretroCore {
     core = "mednafen-gba";
diff --git a/pkgs/applications/emulators/retroarch/cores/atari800.nix b/pkgs/applications/emulators/retroarch/cores/atari800.nix
new file mode 100644
index 000000000000..d749224cb248
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/atari800.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore rec {
+  core = "atari800";
+  version = "0-unstable-2024-10-31";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-atari800";
+    rev = "6a18cb23cc4a7cecabd9b16143d2d7332ae8d44b";
+    hash = "sha256-+cZXHtaXnpU/zCwiDtjkyNMFGDahiHzqV2FoTCRnUWE=";
+  };
+
+  makefile = "Makefile";
+  makeFlags = [ "GIT_VERSION=${builtins.substring 0 7 src.rev}" ];
+
+  meta = {
+    description = "Port of Atari800 to libretro";
+    homepage = "https://github.com/libretro/libretro-atari800";
+    license = lib.licenses.gpl2Only;
+  };
+}
