From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/93] libretro.gw: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:56 +0000
Message-ID: <357228.patch.7fa34b63f8d4@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/7fa34b63f8d49f461981dc94cc99a498184f3143
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/gw.nix          | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/gw.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 5fa0d079d5fe..24a168e349d9 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -163,14 +163,7 @@ lib.makeScope newScope (self: rec {
 
   gpsp = self.callPackage ./cores/gpsp.nix {  };
 
-  gw = mkLibretroCore {
-    core = "gw";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Game and Watch to libretro";
-      license = lib.licenses.zlib;
-    };
-  };
+  gw = self.callPackage ./cores/gw.nix {  };
 
   handy = mkLibretroCore {
     core = "handy";
diff --git a/pkgs/applications/emulators/retroarch/cores/gw.nix b/pkgs/applications/emulators/retroarch/cores/gw.nix
new file mode 100644
index 000000000000..a13eef2799f5
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/gw.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "gw";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "gw-libretro";
+    rev = "435e5cfd4bf6aea03a84259e9b8dba3daf3ff5bd";
+    hash = "sha256-csaOqrZMSk9xZUlGAKgypV38q9XE7K6hLLdBC10g9Ao=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Game and Watch to libretro";
+    homepage = "https://github.com/libretro/gw-libretro";
+    license = lib.licenses.zlib;
+  };
+}
