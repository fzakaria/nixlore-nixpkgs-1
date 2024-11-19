From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/93] libretro.nxengine: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:15 +0000
Message-ID: <357228.patch.b336ab6fa3a8@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/b336ab6fa3a8b7ea2550d124032491e9cddba5cb
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/nxengine.nix    | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/nxengine.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 76dbebe9012e..36edc7cbcd98 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -201,14 +201,7 @@ lib.makeScope newScope (self: rec {
 
   nestopia = self.callPackage ./cores/nestopia.nix {  };
 
-  nxengine = mkLibretroCore {
-    core = "nxengine";
-    makefile = "Makefile";
-    meta = {
-      description = "NXEngine libretro port";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  nxengine = self.callPackage ./cores/nxengine.nix {  };
 
   np2kai = mkLibretroCore rec {
     core = "np2kai";
diff --git a/pkgs/applications/emulators/retroarch/cores/nxengine.nix b/pkgs/applications/emulators/retroarch/cores/nxengine.nix
new file mode 100644
index 000000000000..6754dd7a3926
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/nxengine.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "nxengine";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "nxengine-libretro";
+    rev = "9adc032a5f6aa913d71d22042bb72cb11cf0f4a2";
+    hash = "sha256-8XjZp18lQU3xFNDjIuNsSHn7Mhba8Lze/IeRsy8/U1U=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "NXEngine libretro port";
+    homepage = "https://github.com/libretro/nxengine-libretro";
+    license = lib.licenses.gpl3Only;
+  };
+}
