From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/93] libretro.nestopia: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:14 +0000
Message-ID: <357228.patch.6f50f7cd46b2@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/6f50f7cd46b20d91457e9fe1523b9d35cbe83ff7
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../emulators/retroarch/cores/nestopia.nix    | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/nestopia.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 765caee7a9f9..76dbebe9012e 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -199,15 +199,7 @@ lib.makeScope newScope (self: rec {
 
   neocd = self.callPackage ./cores/neocd.nix {  };
 
-  nestopia = mkLibretroCore {
-    core = "nestopia";
-    makefile = "Makefile";
-    preBuild = "cd libretro";
-    meta = {
-      description = "Nestopia libretro port";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  nestopia = self.callPackage ./cores/nestopia.nix {  };
 
   nxengine = mkLibretroCore {
     core = "nxengine";
diff --git a/pkgs/applications/emulators/retroarch/cores/nestopia.nix b/pkgs/applications/emulators/retroarch/cores/nestopia.nix
new file mode 100644
index 000000000000..4d881e69b281
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/nestopia.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "nestopia";
+  version = "unstable-2024-10-17";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "nestopia";
+    rev = "b932740e8abbe2cda80d06b083fdd8115af1c5d5";
+    hash = "sha256-lIWk3V93vTKZM/jvfLkA06c7DDSEQtLmqRzJUi0TK/4=";
+  };
+
+  makefile = "Makefile";
+  preBuild = "cd libretro";
+
+  meta = {
+    description = "Nestopia libretro port";
+    homepage = "https://github.com/libretro/nestopia";
+    license = lib.licenses.gpl2Only;
+  };
+}
