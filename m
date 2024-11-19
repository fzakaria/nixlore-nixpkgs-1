From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/93] libretro.fmsx: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:50 +0000
Message-ID: <357228.patch.4724ea1666cd@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/4724ea1666cd8e444d5c0e797feeba5eb2bbc29f
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../emulators/retroarch/cores/fmsx.nix        | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/fmsx.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 1dfb91867049..7e597889c956 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -151,15 +151,7 @@ lib.makeScope newScope (self: rec {
 
   flycast = self.callPackage ./cores/flycast.nix {  };
 
-  fmsx = mkLibretroCore {
-    core = "fmsx";
-    makefile = "Makefile";
-    meta = {
-      description = "FMSX libretro port";
-      # Non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  fmsx = self.callPackage ./cores/fmsx.nix {  };
 
   freeintv = mkLibretroCore {
     core = "freeintv";
diff --git a/pkgs/applications/emulators/retroarch/cores/fmsx.nix b/pkgs/applications/emulators/retroarch/cores/fmsx.nix
new file mode 100644
index 000000000000..e888ef1e0693
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/fmsx.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "fmsx";
+  version = "unstable-2024-06-28";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "fmsx-libretro";
+    rev = "cf97a3c6da07d5f8e98c90c907ad987ffea432e0";
+    hash = "sha256-mPgmt05XDnB+eIWtOpBfZ37Cz24VBei1lLLaYsJNeAA=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "FMSX libretro port";
+    homepage = "https://github.com/libretro/fmsx-libretro";
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
