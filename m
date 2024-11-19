From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 85/93] libretro.twenty-fortyeight: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:43 +0000
Message-ID: <357228.patch.9455b06a10aa@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/9455b06a10aac04d94b5c4da276a7526a150e0fc
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  8 +------
 .../retroarch/cores/twenty-fortyeight.nix     | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/twenty-fortyeight.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index c20c529aba84..37b197e3bf2e 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -260,13 +260,7 @@ lib.makeScope newScope (self: rec {
 
   tic80 = self.callPackage ./cores/tic80.nix {  };
 
-  twenty-fortyeight = mkLibretroCore {
-    core = "2048";
-    meta = {
-      description = "Port of 2048 puzzle game to the libretro API";
-      license = lib.licenses.unlicense;
-    };
-  };
+  twenty-fortyeight = self.callPackage ./cores/twenty-fortyeight.nix {  };
 
   vba-m = mkLibretroCore {
     core = "vbam";
diff --git a/pkgs/applications/emulators/retroarch/cores/twenty-fortyeight.nix b/pkgs/applications/emulators/retroarch/cores/twenty-fortyeight.nix
new file mode 100644
index 000000000000..23d72dfead1b
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/twenty-fortyeight.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "2048";
+  version = "unstable-2024-06-28";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-2048";
+    rev = "5474ed1ab880b3296c9860d0943d7de1970c79dd";
+    hash = "sha256-i6bbxsLpSicDDGYKAxTMCMioHHfvBzVokun3PNYgDsc=";
+  };
+
+  meta = {
+    description = "Port of 2048 puzzle game to libretro";
+    homepage = "https://github.com/libretro/libretro-2048";
+    license = lib.licenses.unlicense;
+  };
+}
