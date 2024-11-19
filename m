From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/93] libretro.beetle-wswan: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:32 +0000
Message-ID: <357228.patch.4b51fe0a4966@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/4b51fe0a49668d8753f8c998a1644fe0fab17503
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../retroarch/cores/beetle-wswan.nix          | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/beetle-wswan.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index a6e4edd22ddd..6a6c6abc8ae1 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -111,15 +111,7 @@ lib.makeScope newScope (self: rec {
 
   beetle-vb = self.callPackage ./cores/beetle-vb.nix { };
 
-  beetle-wswan = mkLibretroCore {
-    core = "mednafen-wswan";
-    repo = "beetle-wswan";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Mednafen's WonderSwan core to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  beetle-wswan = self.callPackage ./cores/beetle-wswan.nix { };
 
   blastem = mkLibretroCore {
     core = "blastem";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-wswan.nix b/pkgs/applications/emulators/retroarch/cores/beetle-wswan.nix
new file mode 100644
index 000000000000..14a856a54220
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-wswan.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mednafen-wswan";
+  version = "unstable-2024-06-28";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "beetle-wswan-libretro";
+    rev = "440e9228592a3f603d7d09e8bee707b0163f545f";
+    hash = "sha256-+98gCDBYeqUlFGzX83lwTGqSezLnzWRwapZCn4T37uE=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Mednafen's WonderSwan core to libretro";
+    homepage = "https://github.com/libretro/beetle-wswan-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
