From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/93] libretro.mrboom: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:11 +0000
Message-ID: <357228.patch.418e94858835@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/418e948588356a1b9f04d046ea874c81452db9c4
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/mrboom.nix      | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/mrboom.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 8e2b7acaf0ca..8151a3df5b63 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -193,14 +193,7 @@ lib.makeScope newScope (self: rec {
 
   mgba = self.callPackage ./cores/mgba.nix {  };
 
-  mrboom = mkLibretroCore {
-    core = "mrboom";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Mr.Boom to libretro";
-      license = lib.licenses.mit;
-    };
-  };
+  mrboom = self.callPackage ./cores/mrboom.nix {  };
 
   mupen64plus = mkLibretroCore {
     core = "mupen64plus-next";
diff --git a/pkgs/applications/emulators/retroarch/cores/mrboom.nix b/pkgs/applications/emulators/retroarch/cores/mrboom.nix
new file mode 100644
index 000000000000..017c8325df69
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/mrboom.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore rec {
+  core = "mrboom";
+  version = "unstable-2024-07-01";
+
+  src = fetchFromGitHub {
+    owner = "Javanaise";
+    repo = "mrboom-libretro";
+    rev = "22765ce7176d236d846f504318a51c448d2b469b";
+    hash = "sha256-hzdc4PM/EARNEtpeATo4VohXtkeBra6rCz3tdIgBfVw=";
+    fetchSubmodules = true;
+  };
+
+  makefile = "Makefile";
+  makeFlags = [ "GIT_VERSION=${builtins.substring 0 7 src.rev}" ];
+
+  meta = {
+    description = "Port of Mr.Boom to libretro";
+    homepage = "https://github.com/Javanaise/mrboom-libretro";
+    license = lib.licenses.mit;
+  };
+}
