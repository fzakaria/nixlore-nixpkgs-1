From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/93] libretro.blastem: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:33 +0000
Message-ID: <357228.patch.573e6d71af33@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/573e6d71af33a6e84813dd338030491b9c9b8f30
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +-------
 .../emulators/retroarch/cores/blastem.nix     | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/blastem.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 6a6c6abc8ae1..ed2066a7ba62 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -113,14 +113,7 @@ lib.makeScope newScope (self: rec {
 
   beetle-wswan = self.callPackage ./cores/beetle-wswan.nix { };
 
-  blastem = mkLibretroCore {
-    core = "blastem";
-    meta = {
-      description = "Port of BlastEm to libretro";
-      license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.x86;
-    };
-  };
+  blastem = self.callPackage ./cores/blastem.nix { };
 
   bluemsx = mkLibretroCore {
     core = "bluemsx";
diff --git a/pkgs/applications/emulators/retroarch/cores/blastem.nix b/pkgs/applications/emulators/retroarch/cores/blastem.nix
new file mode 100644
index 000000000000..395d568540ac
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/blastem.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "blastem";
+  version = "unstable-2022-07-26";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "blastem";
+    rev = "277e4a62668597d4f59cadda1cbafb844f981d45";
+    hash = "sha256-EHvKElPw8V5Z6LnMaQXBCdM4niLIlF3aBm8dRbeYXHs=";
+  };
+
+  meta = {
+    description = "Port of BlastEm to libretro";
+    homepage = "https://github.com/libretro/blastem";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.x86;
+  };
+}
