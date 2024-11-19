From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/93] libretro.mame2010: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:03 +0000
Message-ID: <357228.patch.3bb5ff0ceb41@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/3bb5ff0ceb41d527e15e43ef6b9933cf72dd8e40
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +------
 .../emulators/retroarch/cores/mame2010.nix    | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/mame2010.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index aaec6a7f9d89..b2663cd42d39 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -177,16 +177,7 @@ lib.makeScope newScope (self: rec {
 
   mame2003-plus = self.callPackage ./cores/mame2003-plus.nix {  };
 
-  mame2010 = mkLibretroCore {
-    core = "mame2010";
-    makefile = "Makefile";
-    makeFlags = lib.optionals stdenv.hostPlatform.isAarch64 [ "PTR64=1" "ARM_ENABLED=1" "X86_SH2DRC=0" "FORCE_DRC_C_BACKEND=1" ];
-    meta = {
-      description = "Port of MAME ~2010 to libretro, compatible with MAME 0.139 sets";
-      # MAME license, non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  mame2010 = self.callPackage ./cores/mame2010.nix {  };
 
   mame2015 = mkLibretroCore {
     core = "mame2015";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2010.nix b/pkgs/applications/emulators/retroarch/cores/mame2010.nix
new file mode 100644
index 000000000000..529c79b7d9be
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/mame2010.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mame2010";
+  version = "unstable-2024-10-23";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "mame2010-libretro";
+    rev = "c5b413b71e0a290c57fc351562cd47ba75bac105";
+    hash = "sha256-p+uEhxjr/07YJxInhW7oJDr8KurD36JxnSfJo17FOxM=";
+  };
+
+  makefile = "Makefile";
+  makeFlags = lib.optionals stdenv.hostPlatform.isAarch64 [
+    "PTR64=1"
+    "ARM_ENABLED=1"
+    "X86_SH2DRC=0"
+    "FORCE_DRC_C_BACKEND=1"
+  ];
+
+  meta = {
+    description = "Port of MAME ~2010 to libretro, compatible with MAME 0.139 sets";
+    homepage = "https://github.com/libretro/mame2010-libretro";
+    # MAME license, non-commercial clause
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
