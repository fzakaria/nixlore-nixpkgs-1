From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/93] libretro.smsplus-gx: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:32 +0000
Message-ID: <357228.patch.e07d0ce6f693@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/e07d0ce6f693ade3ad14a1300780906cafc8a990
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +-------
 .../emulators/retroarch/cores/smsplus-gx.nix  | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/smsplus-gx.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 918cddf4582e..1b396c396ddf 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -236,14 +236,7 @@ lib.makeScope newScope (self: rec {
 
   scummvm = self.callPackage ./cores/scummvm.nix {  };
 
-  smsplus-gx = mkLibretroCore {
-    core = "smsplus";
-    repo = "smsplus-gx";
-    meta = {
-      description = "SMS Plus GX libretro port";
-      license = lib.licenses.gpl2Plus;
-    };
-  };
+  smsplus-gx = self.callPackage ./cores/smsplus-gx.nix {  };
 
   snes9x = mkLibretroCore {
     core = "snes9x";
diff --git a/pkgs/applications/emulators/retroarch/cores/smsplus-gx.nix b/pkgs/applications/emulators/retroarch/cores/smsplus-gx.nix
new file mode 100644
index 000000000000..3eb69a857811
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/smsplus-gx.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "smsplus";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "smsplus-gx";
+    rev = "c642bbd0680b5959180a420036108893d0aec961";
+    hash = "sha256-SHBrwzLyVZ4Tp/kVCnr4xj2B3pmdg+JUmZUM7hYao64=";
+  };
+
+  meta = {
+    description = "SMS Plus GX libretro port";
+    homepage = "https://github.com/libretro/smsplus-gx";
+    license = lib.licenses.gpl2Plus;
+  };
+}
