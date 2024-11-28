From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] taskwarrior3: remove unneeded nativeBuildInputs
Date: Thu, 28 Nov 2024 16:48:26 +0000
Message-ID: <359893.patch.96f64d381dff@nixpkgs.nixlore.dev>
In-Reply-To: <359893@nixpkgs.nixlore.dev>
References: <359893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359893/commits/96f64d381dff9fb2ddb212766760a805c5d3ef1e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskwarrior3/package.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 8fae12fa1644..9619026b6c61 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -1,15 +1,11 @@
 {
   rustPlatform,
-  rustc,
-  cargo,
-  corrosion,
   lib,
   stdenv,
   fetchFromGitHub,
   cmake,
   libuuid,
   nixosTests,
-  python3,
   xdg-utils,
   installShellFiles,
 }:
@@ -36,18 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "xdg-open" "${lib.getBin xdg-utils}/bin/xdg-open"
   '';
 
-  preConfigure = ''
-    export CMAKE_PREFIX_PATH="${corrosion}:$CMAKE_PREFIX_PATH"
-  '';
-
   strictDeps = true;
   nativeBuildInputs = [
     cmake
-    python3
     installShellFiles
-    corrosion
-    cargo
-    rustc
     rustPlatform.cargoSetupHook
   ];
 
