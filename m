From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/93] libretro.puae: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:27 +0000
Message-ID: <357228.patch.9c4bcd0e97c8@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/9c4bcd0e97c88fa84554d471cdda2c08f00ddc33
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/puae.nix        | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/puae.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 171955eed008..2b24e7963b58 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -226,14 +226,7 @@ lib.makeScope newScope (self: rec {
 
   prosystem = self.callPackage ./cores/prosystem.nix {  };
 
-  puae = mkLibretroCore {
-    core = "puae";
-    makefile = "Makefile";
-    meta = {
-      description = "Amiga emulator based on WinUAE";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  puae = self.callPackage ./cores/puae.nix {  };
 
   quicknes = mkLibretroCore {
     core = "quicknes";
diff --git a/pkgs/applications/emulators/retroarch/cores/puae.nix b/pkgs/applications/emulators/retroarch/cores/puae.nix
new file mode 100644
index 000000000000..9fe0184c36e0
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/puae.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "puae";
+  version = "unstable-2024-10-19";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-uae";
+    rev = "c60e42ef9ad474518d4be859b7c1da2c0c7e1d6f";
+    hash = "sha256-WCkz7BUgYaI+yRhPmNuOKGJC/GxV+n2aeJVn8vhx0Ng=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Amiga emulator based on WinUAE";
+    homepage = "https://github.com/libretro/libretro-uae";
+    license = lib.licenses.gpl2Only;
+  };
+}
