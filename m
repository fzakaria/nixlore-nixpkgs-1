From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/93] libretro.stella2014: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:38 +0000
Message-ID: <357228.patch.0d5079de2d81@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/0d5079de2d817160e21f56056227daf681cc8a58
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/stella2014.nix  | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/stella2014.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index f4b238f4c0bb..87643c0d3451 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -250,14 +250,7 @@ lib.makeScope newScope (self: rec {
 
   stella = self.callPackage ./cores/stella.nix {  };
 
-  stella2014 = mkLibretroCore {
-    core = "stella2014";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Stella ~2014 to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  stella2014 = self.callPackage ./cores/stella2014.nix {  };
 
   swanstation = mkLibretroCore {
     core = "swanstation";
diff --git a/pkgs/applications/emulators/retroarch/cores/stella2014.nix b/pkgs/applications/emulators/retroarch/cores/stella2014.nix
new file mode 100644
index 000000000000..2baf66a65f7b
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/stella2014.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "stella2014";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "stella2014-libretro";
+    rev = "3cc89f0d316d6c924a5e3f4011d17421df58e615";
+    hash = "sha256-2gnFWau7F45SdzoqDUlqYXfXVE1EUPozHZv7BhyRRIA=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Stella ~2014 to libretro";
+    homepage = "https://github.com/libretro/stella2014-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
