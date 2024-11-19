From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/93] libretro.snes9x: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:33 +0000
Message-ID: <357228.patch.e96e989b2651@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/e96e989b265125664f55d70801bf0f122dde71c2
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +-------
 .../emulators/retroarch/cores/snes9x.nix      | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/snes9x.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 1b396c396ddf..182c9e8434cb 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -238,16 +238,7 @@ lib.makeScope newScope (self: rec {
 
   smsplus-gx = self.callPackage ./cores/smsplus-gx.nix {  };
 
-  snes9x = mkLibretroCore {
-    core = "snes9x";
-    makefile = "Makefile";
-    preBuild = "cd libretro";
-    meta = {
-      description = "Port of SNES9x git to libretro";
-      # Non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  snes9x = self.callPackage ./cores/snes9x.nix {  };
 
   snes9x2002 = mkLibretroCore {
     core = "snes9x2002";
diff --git a/pkgs/applications/emulators/retroarch/cores/snes9x.nix b/pkgs/applications/emulators/retroarch/cores/snes9x.nix
new file mode 100644
index 000000000000..dc51fdfc9d3b
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/snes9x.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "snes9x";
+  version = "unstable-2024-10-28";
+
+  src = fetchFromGitHub {
+    owner = "snes9xgit";
+    repo = "snes9x";
+    rev = "fd05ca7df5259a2cd0aa9204f331e0b05126c376";
+    hash = "sha256-o/Rb1XQ7QoI0hKROMFZ9igyH8NN3bMryvyU4oNUqtRA=";
+  };
+
+  makefile = "Makefile";
+  preBuild = "cd libretro";
+
+  meta = {
+    description = "Port of SNES9x git to libretro";
+    homepage = "https://github.com/snes9xgit/snes9x";
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
