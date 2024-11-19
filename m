From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/93] libretro.bsnes-hd: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:36 +0000
Message-ID: <357228.patch.aac2ac2dbc0b@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/aac2ac2dbc0b47a42ff5391f9ca5f7b9a6615fdb
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 24 +-----------
 .../emulators/retroarch/cores/bsnes-hd.nix    | 38 +++++++++++++++++++
 2 files changed, 39 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/bsnes-hd.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 6e94d6cb04e0..da3df1e4b4dd 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -119,29 +119,7 @@ lib.makeScope newScope (self: rec {
 
   bsnes = self.callPackage ./cores/bsnes.nix { };
 
-  bsnes-hd = mkLibretroCore {
-    core = "bsnes-hd-beta";
-    repo = "bsnes-hd";
-    makefile = "GNUmakefile";
-    makeFlags =
-      let
-        # linux = bsd
-        # https://github.com/DerKoun/bsnes-hd/blob/f0b6cf34e9780d53516977ed2de64137a8bcc3c5/bsnes/GNUmakefile#L37
-        platform = if stdenv.hostPlatform.isDarwin then "macos" else "linux";
-      in
-      [
-        "-C"
-        "bsnes"
-        "target=libretro"
-        "platform=${platform}"
-      ];
-    extraBuildInputs = [ xorg.libX11 xorg.libXext ];
-    postBuild = "cd bsnes/out";
-    meta = {
-      description = "Port of bsnes-hd to libretro";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  bsnes-hd = self.callPackage ./cores/bsnes-hd.nix { };
 
   bsnes-mercury = mkLibretroCore {
     core = "bsnes-mercury-accuracy";
diff --git a/pkgs/applications/emulators/retroarch/cores/bsnes-hd.nix b/pkgs/applications/emulators/retroarch/cores/bsnes-hd.nix
new file mode 100644
index 000000000000..33cef08d93bf
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/bsnes-hd.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  xorg,
+}:
+mkLibretroCore {
+  core = "bsnes-hd-beta";
+  version = "unstable-2023-04-26";
+
+  src = fetchFromGitHub {
+    owner = "DerKoun";
+    repo = "bsnes-hd";
+    rev = "f46b6d6368ea93943a30b5d4e79e8ed51c2da5e8";
+    hash = "sha256-Y3FhGtcz7BzwUSBy1SGMuylJdZti/JB8qQnabIkG/dI=";
+  };
+
+  extraBuildInputs = [
+    xorg.libX11
+    xorg.libXext
+  ];
+
+  makefile = "GNUmakefile";
+  makeFlags = [
+    "-C"
+    "bsnes"
+    "target=libretro"
+    "platform=linux"
+  ];
+
+  postBuild = "cd bsnes/out";
+
+  meta = {
+    description = "Port of bsnes-hd to libretro";
+    homepage = "https://github.com/DerKoun/bsnes-hd";
+    license = lib.licenses.gpl3Only;
+  };
+}
