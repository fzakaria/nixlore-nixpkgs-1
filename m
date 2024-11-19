From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 87/93] libretro.vba-next: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:45 +0000
Message-ID: <357228.patch.52d42220c359@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/52d42220c35994fe8d35198228977ae3458c68e4
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 19 ++--------------
 .../emulators/retroarch/cores/vba-next.nix    | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/vba-next.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 37b197e3bf2e..493c2b47056f 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -262,24 +262,9 @@ lib.makeScope newScope (self: rec {
 
   twenty-fortyeight = self.callPackage ./cores/twenty-fortyeight.nix {  };
 
-  vba-m = mkLibretroCore {
-    core = "vbam";
-    repo = "vba-m";
-    makefile = "Makefile";
-    preBuild = "cd src/libretro";
-    meta = {
-      description = "vanilla VBA-M libretro port";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  vba-m = self.callPackage ./cores/vba-m.nix {  };
 
-  vba-next = mkLibretroCore {
-    core = "vba-next";
-    meta = {
-      description = "VBA-M libretro port with modifications for speed";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  vba-next = self.callPackage ./cores/vba-next.nix {  };
 
   vecx = mkLibretroCore {
     core = "vecx";
diff --git a/pkgs/applications/emulators/retroarch/cores/vba-next.nix b/pkgs/applications/emulators/retroarch/cores/vba-next.nix
new file mode 100644
index 000000000000..9027d8501565
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/vba-next.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "vba-next";
+  version = "unstable-2024-06-28";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "vba-next";
+    rev = "2c726f25da75a5600ef5791ce904befe06c4dddd";
+    hash = "sha256-Elb6cOm2oO+3fNUaTXLN4kyhftoJ/oWXD571mXApybs=";
+  };
+
+  meta = {
+    description = "VBA-M libretro port with modifications for speed";
+    homepage = "https://github.com/libretro/vba-next";
+    license = lib.licenses.gpl2Only;
+  };
+}
