From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop.keytar: build against electron's node headers
Date: Tue, 25 Feb 2025 10:49:26 +0000
Message-ID: <384979.patch.063e88549181@nixpkgs.nixlore.dev>
In-Reply-To: <384979@nixpkgs.nixlore.dev>
References: <384979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384979/commits/063e8854918136f8405aa685aca6ac12eeca7c65
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes crash on startup of element-desktop
---
 pkgs/by-name/el/element-desktop/keytar/default.nix | 11 ++++++++++-
 pkgs/by-name/el/element-desktop/package.nix        |  6 ++++--
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/keytar/default.nix b/pkgs/by-name/el/element-desktop/keytar/default.nix
index 4b9411b8f75f..80c1828c3caf 100644
--- a/pkgs/by-name/el/element-desktop/keytar/default.nix
+++ b/pkgs/by-name/el/element-desktop/keytar/default.nix
@@ -10,11 +10,18 @@
   xcbuild,
   fetchNpmDeps,
   npmHooks,
+  electron,
+  runCommand,
 }:
 
 let
   pinData = lib.importJSON ./pin.json;
 
+  electron-headers = runCommand "electron-headers" { } ''
+    mkdir -p $out
+    tar -C $out --strip-components=1 -xvf ${electron.headers}
+  '';
+
 in
 stdenv.mkDerivation rec {
   pname = "keytar";
@@ -48,8 +55,10 @@ stdenv.mkDerivation rec {
     export -f pkg-config
   '';
 
-  # https://nodejs.org/api/os.html#osarch
   npmFlags = [
+    # Make sure the native modules are built against electron's ABI
+    "--nodedir=${electron-headers}"
+    # https://nodejs.org/api/os.html#osarch
     "--arch=${
       if stdenv.hostPlatform.parsed.cpu.name == "i686" then
         "ia32"
diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index f0f92cccb0df..e231764e59bd 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -23,9 +23,11 @@ let
   pinData = import ./element-desktop-pin.nix;
   inherit (pinData.hashes) desktopSrcHash desktopYarnHash;
   executableName = "element-desktop";
-  keytar = callPackage ./keytar { };
-  seshat = callPackage ./seshat { };
   electron = electron_33;
+  keytar = callPackage ./keytar {
+    inherit electron;
+  };
+  seshat = callPackage ./seshat { };
 in
 stdenv.mkDerivation (
   finalAttrs:
