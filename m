From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/93] libretro.flycast: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:49 +0000
Message-ID: <357228.patch.f66bd675c48a@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/f66bd675c48a8f178cc7c6b766281f31a704c0c3
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 13 +------
 .../emulators/retroarch/cores/flycast.nix     | 38 +++++++++++++++++++
 2 files changed, 39 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/flycast.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 0e25640d9dd2..1dfb91867049 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -149,18 +149,7 @@ lib.makeScope newScope (self: rec {
 
   fceumm = self.callPackage ./cores/fceumm.nix {  };
 
-  flycast = mkLibretroCore {
-    core = "flycast";
-    extraNativeBuildInputs = [ cmake ];
-    extraBuildInputs = [ libGL libGLU ];
-    cmakeFlags = [ "-DLIBRETRO=ON" ];
-    makefile = "Makefile";
-    meta = {
-      description = "Flycast libretro port";
-      license = lib.licenses.gpl2Only;
-      platforms = [ "aarch64-linux" "x86_64-linux" ];
-    };
-  };
+  flycast = self.callPackage ./cores/flycast.nix {  };
 
   fmsx = mkLibretroCore {
     core = "fmsx";
diff --git a/pkgs/applications/emulators/retroarch/cores/flycast.nix b/pkgs/applications/emulators/retroarch/cores/flycast.nix
new file mode 100644
index 000000000000..43982c818d2d
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/flycast.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  cmake,
+  libGL,
+  libGLU,
+}:
+mkLibretroCore {
+  core = "flycast";
+  version = "unstable-2024-10-05";
+
+  src = fetchFromGitHub {
+    owner = "flyinghead";
+    repo = "flycast";
+    rev = "d689c50e21bf956913ac607933cd4082eaedc06b";
+    hash = "sha256-XIe1JrKVY4ba5WnKrVofWNpJU5pcwUyDd14ZzaGcf+k=";
+    fetchSubmodules = true;
+  };
+
+  extraNativeBuildInputs = [ cmake ];
+  extraBuildInputs = [
+    libGL
+    libGLU
+  ];
+  cmakeFlags = [ "-DLIBRETRO=ON" ];
+  makefile = "Makefile";
+
+  meta = {
+    description = "Flycast libretro port";
+    homepage = "https://github.com/flyinghead/flycast";
+    license = lib.licenses.gpl2Only;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
