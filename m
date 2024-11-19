From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/93] libretro.fbalpha2012: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:46 +0000
Message-ID: <357228.patch.c0433e2a9cae@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/c0433e2a9caece50821c41f428369de4556485f9
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 11 +-------
 .../emulators/retroarch/cores/fbalpha2012.nix | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/fbalpha2012.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index d76a570bbbaa..749058fef9d9 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -143,16 +143,7 @@ lib.makeScope newScope (self: rec {
 
   eightyone = self.callPackage ./cores/eightyone.nix {  };
 
-  fbalpha2012 = mkLibretroCore {
-    core = "fbalpha2012";
-    makefile = "makefile.libretro";
-    preBuild = "cd svn-current/trunk";
-    meta = {
-      description = "Port of Final Burn Alpha ~2012 to libretro";
-      # Non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  fbalpha2012 = self.callPackage ./cores/fbalpha2012.nix {  };
 
   fbneo = mkLibretroCore {
     core = "fbneo";
diff --git a/pkgs/applications/emulators/retroarch/cores/fbalpha2012.nix b/pkgs/applications/emulators/retroarch/cores/fbalpha2012.nix
new file mode 100644
index 000000000000..17d8e1fe2e07
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/fbalpha2012.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "fbalpha2012";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "fbalpha2012";
+    rev = "77167cea72e808384c136c8c163a6b4975ce7a84";
+    hash = "sha256-giEV09dT/e82bmDlRkxpkW04JcsEZc/enIPecqYtg3c=";
+  };
+
+  makefile = "makefile.libretro";
+  preBuild = "cd svn-current/trunk";
+
+  meta = {
+    description = "Port of Final Burn Alpha ~2012 to libretro";
+    homepage = "https://github.com/libretro/fbalpha2012";
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
