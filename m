From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/93] libretro.genesis-plus-gx: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:54 +0000
Message-ID: <357228.patch.c887658db423@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/c887658db423538949d5e867b3eb9cad7ea38cbb
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +-------
 .../retroarch/cores/genesis-plus-gx.nix       | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/genesis-plus-gx.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 11ac6c5573d1..ebcae71a522f 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -159,14 +159,7 @@ lib.makeScope newScope (self: rec {
 
   gambatte = self.callPackage ./cores/gambatte.nix {  };
 
-  genesis-plus-gx = mkLibretroCore {
-    core = "genesis-plus-gx";
-    meta = {
-      description = "Enhanced Genesis Plus libretro port";
-      # Non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  genesis-plus-gx = self.callPackage ./cores/genesis-plus-gx.nix {  };
 
   gpsp = mkLibretroCore {
     core = "gpsp";
diff --git a/pkgs/applications/emulators/retroarch/cores/genesis-plus-gx.nix b/pkgs/applications/emulators/retroarch/cores/genesis-plus-gx.nix
new file mode 100644
index 000000000000..7754df92f19a
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/genesis-plus-gx.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "genesis-plus-gx";
+  version = "unstable-2024-09-18";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "Genesis-Plus-GX";
+    rev = "7de0f0b6cde9bda1235b448aa607044b3f80ab3c";
+    hash = "sha256-W06vSrGKbXMcXIouW9/fD93sBfwREqIL8HvB3kan0tM=";
+  };
+
+  meta = {
+    description = "Enhanced Genesis Plus libretro port";
+    homepage = "https://github.com/libretro/Genesis-Plus-GX";
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
