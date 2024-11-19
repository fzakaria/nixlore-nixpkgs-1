From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/93] libretro.sameboy: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:29 +0000
Message-ID: <357228.patch.5674d17def50@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/5674d17def505b7ec06e116ab19ca2f778901f3f
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +------
 .../emulators/retroarch/cores/sameboy.nix     | 31 +++++++++++++++++++
 2 files changed, 32 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/sameboy.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 8229512e8a56..c8cf4d96ecd4 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -230,16 +230,7 @@ lib.makeScope newScope (self: rec {
 
   quicknes = self.callPackage ./cores/quicknes.nix {  };
 
-  sameboy = mkLibretroCore {
-    core = "sameboy";
-    extraNativeBuildInputs = [ which hexdump ];
-    preBuild = "cd libretro";
-    makefile = "Makefile";
-    meta = {
-      description = "SameBoy libretro port";
-      license = lib.licenses.mit;
-    };
-  };
+  sameboy = self.callPackage ./cores/sameboy.nix {  };
 
   same_cdi = mkLibretroCore {
     core = "same_cdi";
diff --git a/pkgs/applications/emulators/retroarch/cores/sameboy.nix b/pkgs/applications/emulators/retroarch/cores/sameboy.nix
new file mode 100644
index 000000000000..53ffa7b2fe4b
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/sameboy.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  hexdump,
+  mkLibretroCore,
+  which,
+}:
+mkLibretroCore {
+  core = "sameboy";
+  version = "unstable-2024-06-28";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "sameboy";
+    rev = "51433012a871a44555492273fd22f29867d12655";
+    hash = "sha256-vPT2uRGbXmJ62yig/yk485/TxEEKHJeWdNrM2c0IjKw=";
+  };
+
+  extraNativeBuildInputs = [
+    which
+    hexdump
+  ];
+  preBuild = "cd libretro";
+  makefile = "Makefile";
+
+  meta = {
+    description = "QuickNES libretro port";
+    homepage = "https://github.com/libretro/QuickNES_Core";
+    license = lib.licenses.mit;
+  };
+}
