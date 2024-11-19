From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/93] libretro.scumvmm: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:31 +0000
Message-ID: <357228.patch.9c470f7502c8@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/9c470f7502c8d29531ff4a8664f7977a38dd1368
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +----
 .../emulators/retroarch/cores/scummvm.nix     | 42 +++++++++++++++++++
 2 files changed, 43 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/scummvm.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index c0a09e891259..918cddf4582e 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -234,16 +234,7 @@ lib.makeScope newScope (self: rec {
 
   sameboy = self.callPackage ./cores/sameboy.nix {  };
 
-  scummvm = mkLibretroCore {
-    core = "scummvm";
-    extraBuildInputs = [ fluidsynth libjpeg libvorbis libGLU libGL ];
-    makefile = "Makefile";
-    preConfigure = "cd backends/platform/libretro/build";
-    meta = {
-      description = "Libretro port of ScummVM";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  scummvm = self.callPackage ./cores/scummvm.nix {  };
 
   smsplus-gx = mkLibretroCore {
     core = "smsplus";
diff --git a/pkgs/applications/emulators/retroarch/cores/scummvm.nix b/pkgs/applications/emulators/retroarch/cores/scummvm.nix
new file mode 100644
index 000000000000..6b8cc313913c
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/scummvm.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  fluidsynth,
+  libGL,
+  libGLU,
+  libjpeg,
+  libvorbis,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "scummvm";
+  version = "unstable-2022-04-06";
+
+  # This is the old source code before they upstreamed the source code,
+  # so now the libretro related code lives in the scummvm/scummvm repository.
+  # However this broke the old way we were doing builds, so for now point
+  # to a mirror with the old source code until this issue is fixed.
+  # TODO: switch to libretro/scummvm since this is more up-to-date
+  src = fetchFromGitHub {
+    owner = "libretro-mirrors";
+    repo = "scummvm";
+    rev = "2fb2e4c551c9c1510c56f6e890ee0300b7b3fca3";
+    hash = "sha256-wrlFqu+ONbYH4xMFDByOgySobGrkhVc7kYWI4JzA4ew=";
+  };
+
+  extraBuildInputs = [
+    fluidsynth
+    libjpeg
+    libvorbis
+    libGLU
+    libGL
+  ];
+  makefile = "Makefile";
+  preConfigure = "cd backends/platform/libretro/build";
+
+  meta = {
+    description = "Libretro port of ScummVM";
+    homepage = "https://github.com/libretro-mirrors/scummvm";
+    license = lib.licenses.gpl2Only;
+  };
+}
