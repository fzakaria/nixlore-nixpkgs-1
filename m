From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 83/93] libretro.thepowdertoy: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:41 +0000
Message-ID: <357228.patch.dec2549c0c27@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/dec2549c0c2706d21eff7c9e169dfec444b31f29
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +-------
 .../retroarch/cores/thepowdertoy.nix          | 27 +++++++++++++++++++
 2 files changed, 28 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/thepowdertoy.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 75258a75c789..4d74950466b7 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -256,16 +256,7 @@ lib.makeScope newScope (self: rec {
 
   tgbdual = self.callPackage ./cores/tgbdual.nix {  };
 
-  thepowdertoy = mkLibretroCore {
-    core = "thepowdertoy";
-    extraNativeBuildInputs = [ cmake ];
-    makefile = "Makefile";
-    postBuild = "cd src";
-    meta = {
-      description = "Port of The Powder Toy to libretro";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  thepowdertoy = self.callPackage ./cores/thepowdertoy.nix {  };
 
   tic80 = mkLibretroCore {
     core = "tic80";
diff --git a/pkgs/applications/emulators/retroarch/cores/thepowdertoy.nix b/pkgs/applications/emulators/retroarch/cores/thepowdertoy.nix
new file mode 100644
index 000000000000..2b8358a59803
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/thepowdertoy.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "thepowdertoy";
+  version = "unstable-2024-10-01";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "ThePowderToy";
+    rev = "5d9c749780063b87bd62ddb025dee4241f196f26";
+    hash = "sha256-BYeQ2WZgyvjDH5+akrVP5TlLq6Go3NKXB7zeR9oaaJ8=";
+  };
+
+  extraNativeBuildInputs = [ cmake ];
+  makefile = "Makefile";
+  postBuild = "cd src";
+
+  meta = {
+    description = "Port of The Powder Toy to libretro";
+    homepage = "https://github.com/libretro/ThePowderToy";
+    license = lib.licenses.gpl3Only;
+  };
+}
