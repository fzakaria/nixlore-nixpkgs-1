From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/93] libretro.snes9x2002: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:34 +0000
Message-ID: <357228.patch.6ea1c0b4142d@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/6ea1c0b4142dd1023cb6e48edd86b2191133b487
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../emulators/retroarch/cores/snes9x2002.nix  | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/snes9x2002.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 182c9e8434cb..dbd48ba6c229 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -240,15 +240,7 @@ lib.makeScope newScope (self: rec {
 
   snes9x = self.callPackage ./cores/snes9x.nix {  };
 
-  snes9x2002 = mkLibretroCore {
-    core = "snes9x2002";
-    makefile = "Makefile";
-    meta = {
-      description = "Optimized port/rewrite of SNES9x 1.39 to Libretro";
-      # Non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  snes9x2002 = self.callPackage ./cores/snes9x2002.nix {  };
 
   snes9x2005 = mkLibretroCore {
     core = "snes9x2005";
diff --git a/pkgs/applications/emulators/retroarch/cores/snes9x2002.nix b/pkgs/applications/emulators/retroarch/cores/snes9x2002.nix
new file mode 100644
index 000000000000..f64f31641b56
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/snes9x2002.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "snes9x2002";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "snes9x2002";
+    rev = "a0709ec7dcd6de2fbebb43106bd757b649e3b7cf";
+    hash = "sha256-rrMPhXIsQ48fVvjgZgC3xeqm9k9kwe43oZNzs2d/h1Q=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Optimized port/rewrite of SNES9x 1.39 to Libretro";
+    homepage = "https://github.com/libretro/snes9x2002";
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
