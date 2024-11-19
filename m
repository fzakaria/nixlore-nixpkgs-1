From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/93] libretro.neocd: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:13 +0000
Message-ID: <357228.patch.baa6a603be37@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/baa6a603be37cff416a12d8a95832872b0fd5826
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/neocd.nix       | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/neocd.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 9968263b3b57..765caee7a9f9 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -197,14 +197,7 @@ lib.makeScope newScope (self: rec {
 
   mupen64plus = self.callPackage ./cores/mupen64plus.nix {  };
 
-  neocd = mkLibretroCore {
-    core = "neocd";
-    makefile = "Makefile";
-    meta = {
-      description = "NeoCD libretro port";
-      license = lib.licenses.lgpl3Only;
-    };
-  };
+  neocd = self.callPackage ./cores/neocd.nix {  };
 
   nestopia = mkLibretroCore {
     core = "nestopia";
diff --git a/pkgs/applications/emulators/retroarch/cores/neocd.nix b/pkgs/applications/emulators/retroarch/cores/neocd.nix
new file mode 100644
index 000000000000..17c74d6ab92f
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/neocd.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "neocd";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "neocd_libretro";
+    rev = "5eca2c8fd567b5261251c65ecafa8cf5b179d1d2";
+    hash = "sha256-72tmPCb7AXsamaQsMAPiYpgDR8DER2GTz4hcbN8wy7g=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "NeoCD libretro port";
+    homepage = "https://github.com/libretro/neocd_libretro";
+    license = lib.licenses.lgpl3Only;
+  };
+}
