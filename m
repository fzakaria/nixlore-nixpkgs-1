From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/93] libretro.mesen-s: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:08 +0000
Message-ID: <357228.patch.0d96487b3326@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/0d96487b33262a8e36039978c982bd365c91f618
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +-------
 .../emulators/retroarch/cores/mesen-s.nix     | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/mesen-s.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index faaa202548e0..e1488eee3e52 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -187,16 +187,7 @@ lib.makeScope newScope (self: rec {
 
   mesen = self.callPackage ./cores/mesen.nix {  };
 
-  mesen-s = mkLibretroCore {
-    core = "mesen-s";
-    makefile = "Makefile";
-    preBuild = "cd Libretro";
-    normalizeCore = false;
-    meta = {
-      description = "Port of Mesen-S to libretro";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  mesen-s = self.callPackage ./cores/mesen-s.nix {  };
 
   meteor = mkLibretroCore {
     core = "meteor";
diff --git a/pkgs/applications/emulators/retroarch/cores/mesen-s.nix b/pkgs/applications/emulators/retroarch/cores/mesen-s.nix
new file mode 100644
index 000000000000..5c4ad5996e58
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/mesen-s.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mesen-s";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "mesen-s";
+    rev = "d4fca31a6004041d99b02199688f84c009c55967";
+    hash = "sha256-mGGTLBRJCsNJg57LWSFndIv/LLzEmVRnv6gNbllkV/Y=";
+  };
+
+  makefile = "Makefile";
+  preBuild = "cd Libretro";
+  normalizeCore = false;
+
+  meta = {
+    description = "Port of Mesen-S to libretro";
+    homepage = "https://github.com/libretro/mesen-s";
+    license = lib.licenses.gpl3Only;
+  };
+}
