From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/93] libretro.opera: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:18 +0000
Message-ID: <357228.patch.e1dcc59e2868@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/e1dcc59e2868bc4bff1ec1bfb7b511091ed4e75d
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +-------
 .../emulators/retroarch/cores/opera.nix       | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/opera.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 555e0db1c1d6..f3d922b7a7a7 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -207,16 +207,7 @@ lib.makeScope newScope (self: rec {
 
   o2em = self.callPackage ./cores/o2em.nix {  };
 
-  opera = mkLibretroCore {
-    core = "opera";
-    makefile = "Makefile";
-    makeFlags = [ "CC_PREFIX=${stdenv.cc.targetPrefix}" ];
-    meta = {
-      description = "Opera is a port of 4DO/libfreedo to libretro";
-      # Non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  opera = self.callPackage ./cores/opera.nix {  };
 
   parallel-n64 = mkLibretroCore {
     core = "parallel-n64";
diff --git a/pkgs/applications/emulators/retroarch/cores/opera.nix b/pkgs/applications/emulators/retroarch/cores/opera.nix
new file mode 100644
index 000000000000..90e273c6d2b3
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/opera.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "opera";
+  version = "unstable-2024-10-17";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "opera-libretro";
+    rev = "67a29e60a4d194b675c9272b21b61eaa022f3ba3";
+    hash = "sha256-8896EWNbzVyr3MS1jtWD3pLur7ZvAhhJmrwkW3ayzkU=";
+  };
+
+  makefile = "Makefile";
+  makeFlags = [ "CC_PREFIX=${stdenv.cc.targetPrefix}" ];
+
+  meta = {
+    description = "Opera is a port of 4DO/libfreedo to libretro";
+    homepage = "https://github.com/libretro/libretro-o2em";
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
