From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/93] libretro.mgba: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:10 +0000
Message-ID: <357228.patch.c6f6b7bd4a11@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/c6f6b7bd4a118c6c9f2cd18b95b5ac94f66050c4
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  8 +------
 .../emulators/retroarch/cores/mgba.nix        | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/mgba.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index ad89bea5d98e..8e2b7acaf0ca 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -191,13 +191,7 @@ lib.makeScope newScope (self: rec {
 
   meteor = self.callPackage ./cores/meteor.nix {  };
 
-  mgba = mkLibretroCore {
-    core = "mgba";
-    meta = {
-      description = "Port of mGBA to libretro";
-      license = lib.licenses.mpl20;
-    };
-  };
+  mgba = self.callPackage ./cores/mgba.nix {  };
 
   mrboom = mkLibretroCore {
     core = "mrboom";
diff --git a/pkgs/applications/emulators/retroarch/cores/mgba.nix b/pkgs/applications/emulators/retroarch/cores/mgba.nix
new file mode 100644
index 000000000000..e2f683345740
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/mgba.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mgba";
+  version = "unstable-2024-11-12";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "mgba";
+    rev = "747362c02d2e71ee7c363e8dcb240925be8af906";
+    hash = "sha256-dBhdS6C1H02iwdYDVvJmkPWob81vpmQJdHUHJFAq2vo=";
+  };
+
+  meta = {
+    description = "Port of mGBA to libretro";
+    homepage = "https://github.com/libretro/mgba";
+    license = lib.licenses.mpl20;
+  };
+}
