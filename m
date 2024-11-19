From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/93] libretro.fbneo: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:47 +0000
Message-ID: <357228.patch.b3de16f47c4f@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/b3de16f47c4fa527ec0f033c8102778360d1280d
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +-------
 .../emulators/retroarch/cores/fbneo.nix       | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/fbneo.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 749058fef9d9..6354edf11a29 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -145,16 +145,7 @@ lib.makeScope newScope (self: rec {
 
   fbalpha2012 = self.callPackage ./cores/fbalpha2012.nix {  };
 
-  fbneo = mkLibretroCore {
-    core = "fbneo";
-    makefile = "Makefile";
-    preBuild = "cd src/burner/libretro";
-    meta = {
-      description = "Port of FBNeo to libretro";
-      # Non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  fbneo = self.callPackage ./cores/fbneo.nix {  };
 
   fceumm = mkLibretroCore {
     core = "fceumm";
diff --git a/pkgs/applications/emulators/retroarch/cores/fbneo.nix b/pkgs/applications/emulators/retroarch/cores/fbneo.nix
new file mode 100644
index 000000000000..486d44da6fb3
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/fbneo.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "fbneo";
+  version = "unstable-2024-10-03";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "fbneo";
+    rev = "d72f49f4a45dbfc5a855956d1a75ce2d0601c1c5";
+    hash = "sha256-+T+HQo6IfY8+oE/mOg54Vn9NhasGYNCLXksFdSDT/xE=";
+  };
+
+  makefile = "Makefile";
+  preBuild = "cd src/burner/libretro";
+
+  meta = {
+    description = "Port of FBNeo to libretro";
+    homepage = "https://github.com/libretro/fbneo";
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
