From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbconvert: 1.0.4 -> 1.1.0
Date: Tue, 19 Nov 2024 14:10:53 +0000
Message-ID: <357279.patch.9308c5efcfee@nixpkgs.nixlore.dev>
In-Reply-To: <357279@nixpkgs.nixlore.dev>
References: <357279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357279/commits/9308c5efcfeee9c589e1a15b496136468bbf540b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45599a3be468204c76bd10751abd067bce4dbd0e)
---
 pkgs/by-name/cb/cbconvert/gui.nix     | 27 ++++++++++++++----------
 pkgs/by-name/cb/cbconvert/package.nix | 30 +++------------------------
 2 files changed, 19 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/cb/cbconvert/gui.nix b/pkgs/by-name/cb/cbconvert/gui.nix
index a5721401d31e..8c0c0fba4039 100644
--- a/pkgs/by-name/cb/cbconvert/gui.nix
+++ b/pkgs/by-name/cb/cbconvert/gui.nix
@@ -1,7 +1,10 @@
 {
   buildGoModule,
   cbconvert,
+  cbconvert-gui,
   gtk3,
+  pkg-config,
+  testers,
   wrapGAppsHook3,
 }:
 
@@ -10,18 +13,18 @@ buildGoModule rec {
 
   inherit (cbconvert)
     patches
-    proxyVendor
     src
     tags
     version
     ;
 
-  nativeBuildInputs = cbconvert.nativeBuildInputs ++ [
+  nativeBuildInputs = [
+    pkg-config
     wrapGAppsHook3
   ];
   buildInputs = cbconvert.buildInputs ++ [ gtk3 ];
 
-  vendorHash = "sha256-vvCvKecPszhNCQdgm3mQMb5+486BGZ9sz3R0b70eLeQ=";
+  vendorHash = "sha256-oMW5zfAw2VQSVaB+Z1pE51OtNIFr+PnRMM+oBYNLWxk=";
   modRoot = "cmd/cbconvert-gui";
 
   ldflags = [
@@ -31,16 +34,18 @@ buildGoModule rec {
   ];
 
   postInstall = ''
-    install -D --mode=0644 --target-directory=$out/share/applications/ dist/linux/cbconvert.desktop
-    install -D --mode=0644 --target-directory=$out/icons/hicolor/256x256/apps dist/linux/cbconvert.png
-    install -D --mode=0644 --target-directory=$out/share/thumbnailers dist/linux/cbconvert.thumbnailer
-    install -D --mode=0644 dist/linux/flatpak/io.github.gen2brain.cbconvert.metainfo.xml $out/share/metainfo/cbconvert.metainfo.xml
+    install -D --mode=0644 --target-directory=$out/icons/hicolor/256x256/apps dist/linux/io.github.gen2brain.cbconvert.png
+    install -D --mode=0644 --target-directory=$out/share/applications/ dist/linux/io.github.gen2brain.cbconvert.desktop
+    install -D --mode=0644 --target-directory=$out/share/metainfo dist/linux/io.github.gen2brain.cbconvert.metainfo.xml
+    install -D --mode=0644 --target-directory=$out/share/thumbnailers dist/linux/io.github.gen2brain.cbconvert.thumbnailer
   '';
 
-  postFixup = ''
-    substituteInPlace $out/share/metainfo/cbconvert.metainfo.xml \
-      --replace-fail "io.github.gen2brain.cbconvert" "cbconvert"
-  '';
+  passthru = {
+    tests.version = testers.testVersion {
+      package = cbconvert-gui;
+      command = "cbconvert-gui version";
+    };
+  };
 
   meta = cbconvert.meta // {
     mainProgram = "cbconvert-gui";
diff --git a/pkgs/by-name/cb/cbconvert/package.nix b/pkgs/by-name/cb/cbconvert/package.nix
index 9ab25d493c07..43af077e79c2 100644
--- a/pkgs/by-name/cb/cbconvert/package.nix
+++ b/pkgs/by-name/cb/cbconvert/package.nix
@@ -4,47 +4,28 @@
   callPackage,
   cbconvert,
   fetchFromGitHub,
-  fetchpatch2,
-  imagemagick,
   lib,
   libunarr,
   mupdf-headless,
   nix-update-script,
-  pkg-config,
   testers,
   zlib,
 }:
 
 buildGoModule rec {
   pname = "cbconvert";
-  version = "1.0.4";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "gen2brain";
     repo = "cbconvert";
     rev = "v${version}";
-    hash = "sha256-9x7RXyiQoV2nIVFnG1XHcYfTQiMZ88Ck7uuY7NLK8CA=";
+    hash = "sha256-C2Eox6fpKS0fPB7KFgBn62HKbWYacSVMJK0CkT6+FBU=";
   };
 
-  # Update dependencies in order to use the extlib tag.
-  patches = [
-    (fetchpatch2 {
-      name = "update-dependencies-1.patch";
-      url = "https://github.com/gen2brain/cbconvert/commit/1a36ec17b2c012f278492d60d469b8e8457a6110.patch";
-      hash = "sha256-E+HWYPz9FtU3JAktzIRflF/pHdLfoaciBmjb7UOQYLo=";
-    })
-    (fetchpatch2 {
-      name = "update-dependencies-2.patch";
-      url = "https://github.com/gen2brain/cbconvert/commit/74c5de699413e95133f97666b64a1866f88fedd5.patch";
-      hash = "sha256-rrJsYJHcfNWF90vwUAT3J/gqg22e1gk6I48LsTrYbmU=";
-    })
-  ];
-
-  vendorHash = "sha256-aVInsWvygNH+/h7uQs4hAPOO2gsSkBx+tI+TK77M/hg=";
+  vendorHash = "sha256-uV8aIUKy9HQdZvR3k8CTTrHsh9TyBw21gFTdjR1XJlg=";
   modRoot = "cmd/cbconvert";
 
-  proxyVendor = true;
-
   # The extlib tag forces the github.com/gen2brain/go-unarr module to use external libraries instead of bundled ones.
   tags = [ "extlib" ];
 
@@ -54,13 +35,8 @@ buildGoModule rec {
     "-X main.appVersion=${version}"
   ];
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
   buildInputs = [
     bzip2
-    imagemagick
     libunarr
     mupdf-headless
     zlib
