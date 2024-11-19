From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/93] libretro.prosystem: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:26 +0000
Message-ID: <357228.patch.eb45df7d86ba@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/eb45df7d86baaeef2d52452c2c179544794c103f
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/prosystem.nix   | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/prosystem.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 95ec8eed6a79..171955eed008 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -224,14 +224,7 @@ lib.makeScope newScope (self: rec {
 
   prboom = self.callPackage ./cores/prboom.nix {  };
 
-  prosystem = mkLibretroCore {
-    core = "prosystem";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of ProSystem to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  prosystem = self.callPackage ./cores/prosystem.nix {  };
 
   puae = mkLibretroCore {
     core = "puae";
diff --git a/pkgs/applications/emulators/retroarch/cores/prosystem.nix b/pkgs/applications/emulators/retroarch/cores/prosystem.nix
new file mode 100644
index 000000000000..30aedcb7e346
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/prosystem.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "prosystem";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "prosystem-libretro";
+    rev = "acae250da8d98b8b9707cd499e2a0bf6d8500652";
+    hash = "sha256-AGF3K3meZEEsnzHmMTCsFXBGNvWVELH8a8qET07kP0o=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of ProSystem to libretro";
+    homepage = "https://github.com/libretro/prosystem-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
