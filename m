From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/93] libretro.dosbox: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:42 +0000
Message-ID: <357228.patch.61c780f7b83c@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/61c780f7b83cf978d3ed6a6348ac3f911cf8d489
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/dosbox.nix      | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/dosbox.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index beb5c8393f68..5910a24dabe3 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -135,14 +135,7 @@ lib.makeScope newScope (self: rec {
 
   dolphin = self.callPackage ./cores/dolphin.nix {  };
 
-  dosbox = mkLibretroCore {
-    core = "dosbox";
-    CXXFLAGS = "-std=gnu++11";
-    meta = {
-      description = "Port of DOSBox to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  dosbox = self.callPackage ./cores/dosbox.nix {  };
 
   dosbox-pure = mkLibretroCore {
     core = "dosbox-pure";
diff --git a/pkgs/applications/emulators/retroarch/cores/dosbox.nix b/pkgs/applications/emulators/retroarch/cores/dosbox.nix
new file mode 100644
index 000000000000..50eb9ab55e9f
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/dosbox.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "dosbox";
+  version = "unstable-2022-07-18";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "dosbox-libretro";
+    rev = "b7b24262c282c0caef2368c87323ff8c381b3102";
+    hash = "sha256-PG2eElenlEpu0U/NIh53p0uLqewnEdaq6Aoak5E1P3I=";
+  };
+
+  env.CXXFLAGS = "-std=gnu++11";
+
+  meta = {
+    description = "Port of DOSBox to libretro";
+    homepage = "https://github.com/libretro/dosbox-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
