From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/93] libretro.virtualjaguar: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:47 +0000
Message-ID: <357228.patch.a994304cda56@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/a994304cda565949ebe63ef779b29aa72e2a8ddb
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../retroarch/cores/virtualjaguar.nix         | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/virtualjaguar.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 8c4028f586d5..199939aa498f 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -268,14 +268,7 @@ lib.makeScope newScope (self: rec {
 
   vecx = self.callPackage ./cores/vecx.nix {  };
 
-  virtualjaguar = mkLibretroCore {
-    core = "virtualjaguar";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of VirtualJaguar to libretro";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  virtualjaguar = self.callPackage ./cores/virtualjaguar.nix {  };
 
   yabause = mkLibretroCore {
     core = "yabause";
diff --git a/pkgs/applications/emulators/retroarch/cores/virtualjaguar.nix b/pkgs/applications/emulators/retroarch/cores/virtualjaguar.nix
new file mode 100644
index 000000000000..c90c4b081002
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/virtualjaguar.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "virtualjaguar";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "virtualjaguar-libretro";
+    rev = "48096c1f6f8b98cfff048a5cb4e6a86686631072";
+    hash = "sha256-DLBQQARHqupGGQS8YznDSSMuxQliyt5apGA4Ku2jlYo=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of VirtualJaguar to libretro";
+    homepage = "https://github.com/libretro/virtualjaguar-libretro";
+    license = lib.licenses.gpl3Only;
+  };
+}
