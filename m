From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/93] libretro.hatari: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:58 +0000
Message-ID: <357228.patch.35ec5e76a0bc@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/35ec5e76a0bcb9124b343acdedeb3277bcb285ba
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 12 +-------
 .../emulators/retroarch/cores/hatari.nix      | 28 +++++++++++++++++++
 2 files changed, 29 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/hatari.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 02e47700346f..ce13f44c9efd 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -167,17 +167,7 @@ lib.makeScope newScope (self: rec {
 
   handy = self.callPackage ./cores/handy.nix {  };
 
-  hatari = mkLibretroCore {
-    core = "hatari";
-    extraNativeBuildInputs = [ which ];
-    dontConfigure = true;
-    # zlib is already included in mkLibretroCore as buildInputs
-    makeFlags = [ "EXTERNAL_ZLIB=1" ];
-    meta = {
-      description = "Port of Hatari to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  hatari = self.callPackage ./cores/hatari.nix {  };
 
   mame = mkLibretroCore {
     core = "mame";
diff --git a/pkgs/applications/emulators/retroarch/cores/hatari.nix b/pkgs/applications/emulators/retroarch/cores/hatari.nix
new file mode 100644
index 000000000000..e1ded94dc175
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/hatari.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  which,
+}:
+mkLibretroCore {
+  core = "hatari";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "hatari";
+    rev = "7008194d3f951a157997f67a820578f56f7feee0";
+    hash = "sha256-ZPzwUBaxs2ivE9n9cb5XB5mhixY9b6qIlq7OiVSLbqg=";
+  };
+
+  extraNativeBuildInputs = [ which ];
+  dontConfigure = true;
+  # zlib is already included in mkLibretroCore as buildInputs
+  makeFlags = [ "EXTERNAL_ZLIB=1" ];
+
+  meta = {
+    description = "Port of Hatari to libretro";
+    homepage = "https://github.com/libretro/hatari";
+    license = lib.licenses.gpl2Only;
+  };
+}
