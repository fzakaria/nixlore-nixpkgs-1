From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/93] libretro/stella: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:37 +0000
Message-ID: <357228.patch.5d49f432a20a@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/5d49f432a20a89094edd88778ee48fd937a59df9
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +-------
 .../emulators/retroarch/cores/stella.nix      | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/stella.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index e88262b29a25..f4b238f4c0bb 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -248,16 +248,7 @@ lib.makeScope newScope (self: rec {
 
   snes9x2010 = self.callPackage ./cores/snes9x2010.nix {  };
 
-  stella = mkLibretroCore {
-    core = "stella";
-    makefile = "Makefile";
-    preBuild = "cd src/os/libretro";
-    dontConfigure = true;
-    meta = {
-      description = "Port of Stella to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  stella = self.callPackage ./cores/stella.nix {  };
 
   stella2014 = mkLibretroCore {
     core = "stella2014";
diff --git a/pkgs/applications/emulators/retroarch/cores/stella.nix b/pkgs/applications/emulators/retroarch/cores/stella.nix
new file mode 100644
index 000000000000..891127b278fa
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/stella.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "stella";
+  version = "unstable-2024-11-17";
+
+  src = fetchFromGitHub {
+    owner = "stella-emu";
+    repo = "stella";
+    rev = "0e2ce2771c7d0c9b2dd5c06e3a4746738d3c9e47";
+    hash = "sha256-axt5wvH7WENh1ALPYc+f5XpCv2xPm5jYx26zMhLEt3E=";
+  };
+
+  makefile = "Makefile";
+  preBuild = "cd src/os/libretro";
+  dontConfigure = true;
+
+  meta = {
+    description = "Port of Stella to libretro";
+    homepage = "https://github.com/stella-emu/stella";
+    license = lib.licenses.gpl2Only;
+  };
+}
