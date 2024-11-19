From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/93] libretro.beetle-psx{,-hw}: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:27 +0000
Message-ID: <357228.patch.174f6501e10c@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/174f6501e10c4d806cbcebcf058b2ce937f8ceb2
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 23 +----------
 .../emulators/retroarch/cores/beetle-psx.nix  | 38 +++++++++++++++++++
 2 files changed, 40 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/beetle-psx.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 00a1ef9cad22..24e7f2f7e682 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -99,28 +99,9 @@ lib.makeScope newScope (self: rec {
 
   beetle-pcfx = self.callPackage ./cores/beetle-pcfx.nix { };
 
-  beetle-psx = mkLibretroCore {
-    core = "mednafen-psx";
-    repo = "beetle-psx";
-    makefile = "Makefile";
-    makeFlags = [ "HAVE_HW=0" "HAVE_LIGHTREC=1" ];
-    meta = {
-      description = "Port of Mednafen's PSX Engine core to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  beetle-psx = self.callPackage ./cores/beetle-psx.nix { };
 
-  beetle-psx-hw = mkLibretroCore {
-    core = "mednafen-psx-hw";
-    repo = "beetle-psx";
-    extraBuildInputs = [ libGL libGLU ];
-    makefile = "Makefile";
-    makeFlags = [ "HAVE_VULKAN=1" "HAVE_OPENGL=1" "HAVE_HW=1" "HAVE_LIGHTREC=1" ];
-    meta = {
-      description = "Port of Mednafen's PSX Engine (with HW accel) core to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  beetle-psx-hw = self.beetle-psx.override { withHw = true; };
 
   beetle-saturn = mkLibretroCore {
     core = "mednafen-saturn";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-psx.nix b/pkgs/applications/emulators/retroarch/cores/beetle-psx.nix
new file mode 100644
index 000000000000..2c76381d3bb4
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-psx.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  libGL,
+  libGLU,
+  fetchFromGitHub,
+  mkLibretroCore,
+  withHw ? false,
+}:
+mkLibretroCore {
+  core = "mednafen-psx" + lib.optionalString withHw "-hw";
+  version = "unstable-2024-11-15";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "beetle-psx-libretro";
+    rev = "1068cb8dbd6f312664ecf5901625cab4a6533204";
+    hash = "sha256-ioAnpz6OkHWPaYE0uTEvnHV+vGzq02bQ4oUP8jW6/YA=";
+  };
+
+  extraBuildInputs = lib.optionals withHw [
+    libGL
+    libGLU
+  ];
+
+  makefile = "Makefile";
+  makeFlags = [
+    "HAVE_HW=${if withHw then "1" else "0"}"
+    "HAVE_LIGHTREC=1"
+  ];
+
+  meta = {
+    description =
+      "Port of Mednafen's PSX Engine core to libretro"
+      + lib.optionalString withHw " (with hardware acceleration support)";
+    homepage = "https://github.com/libretro/beetle-psx-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
