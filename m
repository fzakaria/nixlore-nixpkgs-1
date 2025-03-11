From: "Katharina Fey" <kookie@spacekookie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratman: 0.4.0 -> 0.7.0
Date: Tue, 11 Mar 2025 20:45:41 +0000
Message-ID: <389084.patch.5e1e40d2ef41@nixpkgs.nixlore.dev>
In-Reply-To: <389084@nixpkgs.nixlore.dev>
References: <389084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389084/commits/5e1e40d2ef415b0e0edfe254004c9f9e1b43a0a6
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratman/package.nix | 68 ++++++++++++------------------
 1 file changed, 28 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/ra/ratman/package.nix b/pkgs/by-name/ra/ratman/package.nix
index 00561582016d..09e8b91d7568 100644
--- a/pkgs/by-name/ra/ratman/package.nix
+++ b/pkgs/by-name/ra/ratman/package.nix
@@ -1,85 +1,73 @@
 {
   lib,
-  fetchFromGitLab,
+  fetchFromGitea,
+  fetchNpmDeps,
   installShellFiles,
-  libsodium,
   pkg-config,
-  protobuf,
   rustPlatform,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
+  npmHooks,
   stdenv,
-  nodejs_20,
+  nodejs,
+  udev,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "ratman";
-  version = "0.4.0";
+  version = "0.7.0";
 
-  src = fetchFromGitLab {
-    domain = "git.irde.st";
-    owner = "we";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "irdest";
     repo = "irdest";
-    rev = "${pname}-${version}";
-    sha256 = "sha256-ZZ7idZ67xvQFmQJqIFU/l77YU+yDQOqNthX5NR/l4k8=";
+    rev = "${version}";
+    sha256 = "sha256-OuKUZSvIUekhbe1LoEFBL8+sU2KLXBsp1JCEEuxkUlk=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-YfELSorpW5qWKrkW+oHwMarTo5oZcBRp13wzmFnacg4=";
+  cargoHash = "sha256-H1XE+khN6sU9WTM87foEQRTK0u5fgDZvoG3//hvd464=";
 
   nativeBuildInputs = [
-    protobuf
     pkg-config
     installShellFiles
   ];
 
+  buildInputs = [ udev ];
+
   cargoBuildFlags = [
-    "--all-features"
     "-p"
-    "ratman"
+    "ratmand"
+    "-p"
+    "ratman-tools"
   ];
   cargoTestFlags = cargoBuildFlags;
 
-  buildInputs = [ libsodium ];
-
-  postInstall = ''
-    installManPage docs/man/ratmand.1
-  '';
-
-  SODIUM_USE_PKG_CONFIG = 1;
-
   dashboard = stdenv.mkDerivation rec {
     pname = "ratman-dashboard";
     inherit version src;
     sourceRoot = "${src.name}/ratman/dashboard";
 
-    yarnOfflineCache = fetchYarnDeps {
-      yarnLock = src + "/ratman/dashboard/yarn.lock";
-      sha256 = "sha256-pWjKL41r/bTvWv+5qCgCFVL9+o64BiV2/ISdLeKEOqE=";
+    npmDeps = fetchNpmDeps {
+      name = "${pname}-${version}-npm-deps";
+      src = "${src}/ratman/dashboard";
+      hash = "sha256-47L4V/Vf8DK3q63MYw3x22+rzIN3UPD0N/REmXh5h3w=";
     };
 
     nativeBuildInputs = [
-      nodejs_20
-      yarnConfigHook
-      yarnBuildHook
+      nodejs
+      npmHooks.npmConfigHook
+      npmHooks.npmBuildHook
     ];
 
-    outputs = [
-      "out"
-      "dist"
-    ];
+    npmBuildScript = "build";
 
     installPhase = ''
-      cp -R . $out
-
-      mv $out/dist $dist
-      ln -s $dist $out/dist
+      mkdir $out
+      cp -r dist/* $out/
     '';
   };
 
   prePatch = ''
-    cp -r ${dashboard.dist} ratman/dashboard/dist
+    cp -r ${dashboard} ratman/dashboard/dist
   '';
 
   meta = with lib; {
