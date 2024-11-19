From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/93] libretro.same_cdi: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:30 +0000
Message-ID: <357228.patch.ba77247b37f6@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/ba77247b37f615083cfa807852b3dd19aa878c90
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 15 +------
 .../emulators/retroarch/cores/same_cdi.nix    | 44 +++++++++++++++++++
 2 files changed, 46 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/same_cdi.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index c8cf4d96ecd4..c0a09e891259 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -230,20 +230,9 @@ lib.makeScope newScope (self: rec {
 
   quicknes = self.callPackage ./cores/quicknes.nix {  };
 
-  sameboy = self.callPackage ./cores/sameboy.nix {  };
+  same_cdi = self.callPackage ./cores/same_cdi.nix {  }; # the name is not a typo
 
-  same_cdi = mkLibretroCore {
-    core = "same_cdi";
-    extraNativeBuildInputs = [ python3 ];
-    extraBuildInputs = [ alsa-lib libGLU libGL portaudio xorg.libX11 ];
-    # FIXME: build fail with GCC13:
-    # error: 'uint8_t' in namespace 'std' does not name a type; did you mean 'wint_t'?
-    stdenv = gcc12Stdenv;
-    meta = {
-      description = "SAME_CDI is a libretro core to play CD-i games";
-      license = with lib.licenses; [ bsd3 gpl2Plus ];
-    };
-  };
+  sameboy = self.callPackage ./cores/sameboy.nix {  };
 
   scummvm = mkLibretroCore {
     core = "scummvm";
diff --git a/pkgs/applications/emulators/retroarch/cores/same_cdi.nix b/pkgs/applications/emulators/retroarch/cores/same_cdi.nix
new file mode 100644
index 000000000000..365b2c5cefc0
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/same_cdi.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  alsa-lib,
+  fetchFromGitHub,
+  gcc12Stdenv,
+  libGL,
+  libGLU,
+  mkLibretroCore,
+  portaudio,
+  python3,
+  xorg,
+}:
+mkLibretroCore {
+  core = "same_cdi";
+  version = "unstable-2023-02-28";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "same_cdi";
+    rev = "54cf493c2dee4c46666059c452f8aaaa0bd7c8e0";
+    hash = "sha256-/+4coMzj/o82Q04Z65DQiPaykK6N56W6PRQLtyJOd8E=";
+  };
+
+  extraNativeBuildInputs = [ python3 ];
+  extraBuildInputs = [
+    alsa-lib
+    libGL
+    libGLU
+    portaudio
+    xorg.libX11
+  ];
+  # FIXME = build fail with GCC13:
+  # error = 'uint8_t' in namespace 'std' does not name a type; did you mean 'wint_t'?
+  stdenv = gcc12Stdenv;
+
+  meta = {
+    description = "SAME_CDI is a libretro core to play CD-i games";
+    homepage = "https://github.com/libretro/same_cdi";
+    license = with lib.licenses; [
+      bsd3
+      gpl2Plus
+    ];
+  };
+}
