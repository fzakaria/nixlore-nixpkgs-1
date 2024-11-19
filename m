From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/93] libretro.mesen: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:07 +0000
Message-ID: <357228.patch.87fbbb55802b@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/87fbbb55802b669257d695529038ccecf9999e1c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../emulators/retroarch/cores/mesen.nix       | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/mesen.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 34cf35ee8b56..faaa202548e0 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -185,15 +185,7 @@ lib.makeScope newScope (self: rec {
 
   melonds = self.callPackage ./cores/melonds.nix {  };
 
-  mesen = mkLibretroCore {
-    core = "mesen";
-    makefile = "Makefile";
-    preBuild = "cd Libretro";
-    meta = {
-      description = "Port of Mesen to libretro";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  mesen = self.callPackage ./cores/mesen.nix {  };
 
   mesen-s = mkLibretroCore {
     core = "mesen-s";
diff --git a/pkgs/applications/emulators/retroarch/cores/mesen.nix b/pkgs/applications/emulators/retroarch/cores/mesen.nix
new file mode 100644
index 000000000000..8f75096ff72c
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/mesen.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mesen";
+  version = "unstable-2024-06-09";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "mesen";
+    rev = "91db6be681f70b2080525c267af6132555323ea1";
+    hash = "sha256-rw/bwHaeglO/DPeOCFHAWF5Y5DXVKiteO4bWZjTB4rI=";
+  };
+
+  makefile = "Makefile";
+  preBuild = "cd Libretro";
+
+  meta = {
+    description = "Port of Mesen to libretro";
+    homepage = "https://github.com/libretro/mesen";
+    license = lib.licenses.gpl3Only;
+  };
+}
