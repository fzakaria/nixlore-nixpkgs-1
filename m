From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/93] libretro.eightyone: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:45 +0000
Message-ID: <357228.patch.880d3c566527@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/880d3c5665271511d1790240097f6151d14b0c5a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +-------
 .../emulators/retroarch/cores/eightyone.nix   | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/eightyone.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index e8f6369c6d4f..d76a570bbbaa 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -141,14 +141,7 @@ lib.makeScope newScope (self: rec {
 
   easyrpg = self.callPackage ./cores/easyrpg.nix {  };
 
-  eightyone = mkLibretroCore {
-    core = "81";
-    repo = "eightyone";
-    meta = {
-      description = "Port of EightyOne to libretro";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  eightyone = self.callPackage ./cores/eightyone.nix {  };
 
   fbalpha2012 = mkLibretroCore {
     core = "fbalpha2012";
diff --git a/pkgs/applications/emulators/retroarch/cores/eightyone.nix b/pkgs/applications/emulators/retroarch/cores/eightyone.nix
new file mode 100644
index 000000000000..e17e03605ec7
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/eightyone.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "81";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "81-libretro";
+    rev = "ffc99f27f092addc9ddd34dd0e3a3d4d1c053cbf";
+    hash = "sha256-3AIXk3LJHZHWIojMeo2BJHWYDHQ17WVbkwjFhXM14ZE=";
+  };
+
+  meta = {
+    description = "Port of EightyOne to libretro";
+    homepage = "https://github.com/libretro/81-libretro";
+    license = lib.licenses.gpl3Only;
+  };
+}
