From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/93] libretro.beetle-saturn: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:28 +0000
Message-ID: <357228.patch.53e34f072109@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/53e34f0721098ac7cf276e2ce44e862e9063eba8
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +-------
 .../retroarch/cores/beetle-saturn.nix         | 28 +++++++++++++++++++
 2 files changed, 29 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/beetle-saturn.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 24e7f2f7e682..cd49e0d1a88c 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -103,16 +103,7 @@ lib.makeScope newScope (self: rec {
 
   beetle-psx-hw = self.beetle-psx.override { withHw = true; };
 
-  beetle-saturn = mkLibretroCore {
-    core = "mednafen-saturn";
-    repo = "beetle-saturn";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Mednafen's Saturn core to libretro";
-      license = lib.licenses.gpl2Only;
-      platforms = [ "aarch64-linux" "x86_64-linux" ];
-    };
-  };
+  beetle-saturn = self.callPackage ./cores/beetle-saturn.nix { };
 
   beetle-supafaust = mkLibretroCore {
     core = "mednafen-supafaust";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-saturn.nix b/pkgs/applications/emulators/retroarch/cores/beetle-saturn.nix
new file mode 100644
index 000000000000..196453f1a171
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-saturn.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mednafen-saturn";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "beetle-saturn-libretro";
+    rev = "0a78a9a5ab0088ba19f21e028dda9f4b4d7c9e48";
+    hash = "sha256-WNQhtaYBg7JqPdxcD0cLRjr2pSda6Xmx/WWYzyu5u9c=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Mednafen's Saturn core to libretro";
+    homepage = "https://github.com/libretro/beetle-saturn-libretro";
+    license = lib.licenses.gpl2Only;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
