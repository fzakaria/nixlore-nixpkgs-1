From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/93] libretro.beetle-pcfx: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:26 +0000
Message-ID: <357228.patch.dc0eba7c0ddb@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/dc0eba7c0ddb389db60de2597b22064f3b5d608f
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../emulators/retroarch/cores/beetle-pcfx.nix | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/beetle-pcfx.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 3860a11cb142..00a1ef9cad22 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -97,15 +97,7 @@ lib.makeScope newScope (self: rec {
 
   beetle-pce-fast = self.callPackage ./cores/beetle-pce-fast.nix { };
 
-  beetle-pcfx = mkLibretroCore {
-    core = "mednafen-pcfx";
-    repo = "beetle-pcfx";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Mednafen's PCFX core to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  beetle-pcfx = self.callPackage ./cores/beetle-pcfx.nix { };
 
   beetle-psx = mkLibretroCore {
     core = "mednafen-psx";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-pcfx.nix b/pkgs/applications/emulators/retroarch/cores/beetle-pcfx.nix
new file mode 100644
index 000000000000..d53405fb3cb2
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-pcfx.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mednafen-pcfx";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "beetle-pcfx-libretro";
+    rev = "dd04cef9355286488a1d78ff18c4c848a1575540";
+    hash = "sha256-oFBuriCbJWjgPH9RRAM/XUvkW0gKXnvs7lmBpJpWewo=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Mednafen's PCFX core to libretro";
+    homepage = "https://github.com/libretro/beetle-pcfx-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
