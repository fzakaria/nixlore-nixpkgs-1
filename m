From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/93] libretro.dosbox-pure: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:43 +0000
Message-ID: <357228.patch.12a9521009bc@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/12a9521009bcd0d430ff0975b7307c6d4d8b5962
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +-------
 .../emulators/retroarch/cores/dosbox-pure.nix | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/dosbox-pure.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 5910a24dabe3..627f8e0c1f45 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -137,16 +137,7 @@ lib.makeScope newScope (self: rec {
 
   dosbox = self.callPackage ./cores/dosbox.nix {  };
 
-  dosbox-pure = mkLibretroCore {
-    core = "dosbox-pure";
-    CXXFLAGS = "-std=gnu++11";
-    hardeningDisable = [ "format" ];
-    makefile = "Makefile";
-    meta = {
-      description = "Port of DOSBox to libretro aiming for simplicity and ease of use";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  dosbox-pure = self.callPackage ./cores/dosbox-pure.nix {  };
 
   easyrpg = mkLibretroCore {
     core = "easyrpg";
diff --git a/pkgs/applications/emulators/retroarch/cores/dosbox-pure.nix b/pkgs/applications/emulators/retroarch/cores/dosbox-pure.nix
new file mode 100644
index 000000000000..152ad2e280af
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/dosbox-pure.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "dosbox-pure";
+  version = "unstable-2024-09-28";
+
+  src = fetchFromGitHub {
+    owner = "schellingb";
+    repo = "dosbox-pure";
+    rev = "9b4147fd14332a7354c9b76fa72653bda2d919e9";
+    hash = "sha256-lzRBzBMIQ3X+VAHK8pl/HYELecTkdFlWJI7C1csmZ7I=";
+  };
+
+  hardeningDisable = [ "format" ];
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of DOSBox to libretro aiming for simplicity and ease of use";
+    homepage = "https://github.com/schellingb/dosbox-pure";
+    license = lib.licenses.gpl2Only;
+  };
+}
