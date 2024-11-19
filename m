From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/93] libretro.melonds: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:06 +0000
Message-ID: <357228.patch.bd99bc46159b@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/bd99bc46159b80e8c3d435bde052563e8b1e884e
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +------
 .../emulators/retroarch/cores/melonds.nix     | 30 +++++++++++++++++++
 2 files changed, 31 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/melonds.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 2d28737fcc2e..34cf35ee8b56 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -183,15 +183,7 @@ lib.makeScope newScope (self: rec {
 
   mame2016 = self.callPackage ./cores/mame2016.nix {  };
 
-  melonds = mkLibretroCore {
-    core = "melonds";
-    extraBuildInputs = [ libGL libGLU ];
-    makefile = "Makefile";
-    meta = {
-      description = "Port of MelonDS to libretro";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  melonds = self.callPackage ./cores/melonds.nix {  };
 
   mesen = mkLibretroCore {
     core = "mesen";
diff --git a/pkgs/applications/emulators/retroarch/cores/melonds.nix b/pkgs/applications/emulators/retroarch/cores/melonds.nix
new file mode 100644
index 000000000000..a7adaf2fbb3b
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/melonds.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  libGLU,
+  libGL,
+}:
+mkLibretroCore {
+  core = "melonds";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "melonds";
+    rev = "7a3c11ff970cd36ca806961fae6db94b30dd5401";
+    hash = "sha256-YGkRdth7qdATcZpJkBd5MGOJFG1AbeJhAnyir+ssZYA=";
+  };
+
+  extraBuildInputs = [
+    libGLU
+    libGL
+  ];
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of MelonDS to libretro";
+    homepage = "https://github.com/libretro/melonds";
+    license = lib.licenses.gpl3Only;
+  };
+}
