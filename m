From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/93] libretro.o2em: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:17 +0000
Message-ID: <357228.patch.45d04e07a4d2@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/45d04e07a4d20b944111f952bcfcda2f668b2dec
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/o2em.nix        | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/o2em.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 1e617d342980..555e0db1c1d6 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -205,14 +205,7 @@ lib.makeScope newScope (self: rec {
 
   nxengine = self.callPackage ./cores/nxengine.nix {  };
 
-  o2em = mkLibretroCore {
-    core = "o2em";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of O2EM to libretro";
-      license = lib.licenses.artistic1;
-    };
-  };
+  o2em = self.callPackage ./cores/o2em.nix {  };
 
   opera = mkLibretroCore {
     core = "opera";
diff --git a/pkgs/applications/emulators/retroarch/cores/o2em.nix b/pkgs/applications/emulators/retroarch/cores/o2em.nix
new file mode 100644
index 000000000000..504deb49a268
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/o2em.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "o2em";
+  version = "unstable-2024-06-28";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-o2em";
+    rev = "c8f458d035392963823fbb50db0cec0033d9315f";
+    hash = "sha256-riqMXm+3BG4Gz0wrmVFxtVhuMRtZHZqCViAupp/Q42U=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of O2EM to libretro";
+    homepage = "https://github.com/libretro/libretro-o2em";
+    license = lib.licenses.artistic1;
+  };
+}
