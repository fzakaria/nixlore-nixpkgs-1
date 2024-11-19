From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/93] libretro.handy: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:57 +0000
Message-ID: <357228.patch.7cc0ad3bf932@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/7cc0ad3bf932a6643b24a3221de5b0d0ff18d372
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/handy.nix       | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/handy.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 24a168e349d9..02e47700346f 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -165,14 +165,7 @@ lib.makeScope newScope (self: rec {
 
   gw = self.callPackage ./cores/gw.nix {  };
 
-  handy = mkLibretroCore {
-    core = "handy";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Handy to libretro";
-      license = lib.licenses.zlib;
-    };
-  };
+  handy = self.callPackage ./cores/handy.nix {  };
 
   hatari = mkLibretroCore {
     core = "hatari";
diff --git a/pkgs/applications/emulators/retroarch/cores/handy.nix b/pkgs/applications/emulators/retroarch/cores/handy.nix
new file mode 100644
index 000000000000..9dd5c58f9fcc
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/handy.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "handy";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-handy";
+    rev = "4e9e072796e5552a9d57f6ab83b3f85f27b17fb6";
+    hash = "sha256-ThzFEqLCX2JC06n6GZgkGzX5sFY5CxFDjkeekXRmbXY=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Handy to libretro";
+    homepage = "https://github.com/libretro/libretro-handy";
+    license = lib.licenses.zlib;
+  };
+}
