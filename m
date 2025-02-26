From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop.keytar: build against electron's node headers (#384979)
Date: Wed, 26 Feb 2025 12:48:21 +0000
Message-ID: <385247.patch.00e9c142c856@nixpkgs.nixlore.dev>
In-Reply-To: <385247@nixpkgs.nixlore.dev>
References: <385247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385247/commits/00e9c142c856811ca684c409dc95742d006f7ef6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes crash on startup of element-desktop

(cherry picked from commit 2cbcb0822d456afaa1cbf48f2e53e4c18de786af)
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
index f20eb2e983cb..36bf72726794 100644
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
