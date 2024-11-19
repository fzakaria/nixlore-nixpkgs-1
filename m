From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/93] libretro.np2kai: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:16 +0000
Message-ID: <357228.patch.d9c95ab53e4d@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/d9c95ab53e4d71f90ac75e0b29a142e0d6926b0c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 16 ++--------
 .../emulators/retroarch/cores/np2kai.nix      | 31 +++++++++++++++++++
 2 files changed, 33 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/np2kai.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 36edc7cbcd98..1e617d342980 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -201,21 +201,9 @@ lib.makeScope newScope (self: rec {
 
   nestopia = self.callPackage ./cores/nestopia.nix {  };
 
-  nxengine = self.callPackage ./cores/nxengine.nix {  };
+  np2kai = self.callPackage ./cores/np2kai.nix {  };
 
-  np2kai = mkLibretroCore rec {
-    core = "np2kai";
-    makeFlags = [
-      # See https://github.com/AZO234/NP2kai/tags
-      "NP2KAI_VERSION=rev.22"
-      "NP2KAI_HASH=${(getCoreSrc core).rev}"
-    ];
-    preBuild = "cd sdl";
-    meta = {
-      description = "Neko Project II kai libretro port";
-      license = lib.licenses.mit;
-    };
-  };
+  nxengine = self.callPackage ./cores/nxengine.nix {  };
 
   o2em = mkLibretroCore {
     core = "o2em";
diff --git a/pkgs/applications/emulators/retroarch/cores/np2kai.nix b/pkgs/applications/emulators/retroarch/cores/np2kai.nix
new file mode 100644
index 000000000000..f840b04327cf
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/np2kai.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore rec {
+  core = "np2kai";
+  version = "unstable-2024-11-03";
+
+  src = fetchFromGitHub {
+    owner = "AZO234";
+    repo = "NP2kai";
+    rev = "4b109eaac4f79b04065ff5025319fce51537e04d";
+    hash = "sha256-tRFvK8d5Y/umy/b1BKN85ZSaDWyK95hII4RVng7A5uU=";
+    fetchSubmodules = true;
+  };
+
+  makeFlags = [
+    # See https://github.com/AZO234/NP2kai/tags
+    "NP2KAI_VERSION=rev.22"
+    "NP2KAI_HASH=${builtins.substring 0 7 src.rev}"
+  ];
+
+  preBuild = "cd sdl";
+
+  meta = {
+    description = "Neko Project II kai libretro port";
+    homepage = "https://github.com/AZO234/NP2kai";
+    license = lib.licenses.mit;
+  };
+}
