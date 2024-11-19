From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 88/93] libretro.vecx: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:46 +0000
Message-ID: <357228.patch.0c15ac65d46b@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/0c15ac65d46b3a10fa66ab1a353657316ab2fc35
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +-----
 .../emulators/retroarch/cores/vecx.nix        | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/vecx.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 493c2b47056f..8c4028f586d5 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -266,14 +266,7 @@ lib.makeScope newScope (self: rec {
 
   vba-next = self.callPackage ./cores/vba-next.nix {  };
 
-  vecx = mkLibretroCore {
-    core = "vecx";
-    extraBuildInputs = [ libGL libGLU ];
-    meta = {
-      description = "Port of Vecx to libretro";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  vecx = self.callPackage ./cores/vecx.nix {  };
 
   virtualjaguar = mkLibretroCore {
     core = "virtualjaguar";
diff --git a/pkgs/applications/emulators/retroarch/cores/vecx.nix b/pkgs/applications/emulators/retroarch/cores/vecx.nix
new file mode 100644
index 000000000000..664f01b73849
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/vecx.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  libGL,
+  libGLU,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "vecx";
+  version = "unstable-2024-06-28";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-vecx";
+    rev = "0e48a8903bd9cc359da3f7db783f83e22722c0cf";
+    hash = "sha256-lB8NSaxDbN2qljhI0M/HFDuN0D/wMhFUQXhfSdGHsHU=";
+  };
+
+  extraBuildInputs = [
+    libGL
+    libGLU
+  ];
+
+  meta = {
+    description = "VBA-M libretro port with modifications for speed";
+    homepage = "https://github.com/libretro/libretro-vecx";
+    license = lib.licenses.gpl3Only;
+  };
+}
