From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/93] libretro.meteor: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:09 +0000
Message-ID: <357228.patch.13130827a8a4@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/13130827a8a4ca93328469646c0e592834e6aab2
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../emulators/retroarch/cores/meteor.nix      | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/meteor.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index e1488eee3e52..ad89bea5d98e 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -189,15 +189,7 @@ lib.makeScope newScope (self: rec {
 
   mesen-s = self.callPackage ./cores/mesen-s.nix {  };
 
-  meteor = mkLibretroCore {
-    core = "meteor";
-    makefile = "Makefile";
-    preBuild = "cd libretro";
-    meta = {
-      description = "Port of Meteor to libretro";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  meteor = self.callPackage ./cores/meteor.nix {  };
 
   mgba = mkLibretroCore {
     core = "mgba";
diff --git a/pkgs/applications/emulators/retroarch/cores/meteor.nix b/pkgs/applications/emulators/retroarch/cores/meteor.nix
new file mode 100644
index 000000000000..c6e656f698af
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/meteor.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "meteor";
+  version = "unstable-2020-12-28";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "meteor-libretro";
+    rev = "e533d300d0561564451bde55a2b73119c768453c";
+    hash = "sha256-zMkgzUz2rk0SD5ojY4AqaDlNM4k4QxuUxVBRBcn6TqQ=";
+  };
+
+  makefile = "Makefile";
+  preBuild = "cd libretro";
+
+  meta = {
+    description = "Port of Meteor to libretro";
+    homepage = "https://github.com/libretro/meteor";
+    license = lib.licenses.gpl3Only;
+  };
+}
