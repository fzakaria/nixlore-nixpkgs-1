From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rmfakecloud: build the webui together with the app
Date: Sat, 23 Nov 2024 05:33:50 +0000
Message-ID: <358324.patch.de4a766794e7@nixpkgs.nixlore.dev>
In-Reply-To: <358324@nixpkgs.nixlore.dev>
References: <358324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358324/commits/de4a766794e72248d0c3ef23a2dab7843e564e15
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids maintaining an artificial derivation for the web UI,
and hopefully will allow the auto-update bot to make PRs for further
updates
---
 pkgs/by-name/rm/rmfakecloud/package.nix | 41 +++++++++++++++-------
 pkgs/by-name/rm/rmfakecloud/webui.nix   | 46 -------------------------
 2 files changed, 29 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/rm/rmfakecloud/webui.nix

diff --git a/pkgs/by-name/rm/rmfakecloud/package.nix b/pkgs/by-name/rm/rmfakecloud/package.nix
index dfd9269f764e..e57dc8350084 100644
--- a/pkgs/by-name/rm/rmfakecloud/package.nix
+++ b/pkgs/by-name/rm/rmfakecloud/package.nix
@@ -2,8 +2,9 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  callPackage,
   enableWebui ? true,
+  pnpm_9,
+  nodejs,
   nixosTests,
 }:
 
@@ -20,17 +21,33 @@ buildGoModule rec {
 
   vendorHash = "sha256-9tfxE03brUvCYusmewiqNpCkKyIS9qePqylrzDWrJLY=";
 
-  ui = callPackage ./webui.nix { inherit version src; };
-
-  postPatch =
-    if enableWebui then
-      ''
-        cp -a ${ui} ui/dist
-      ''
-    else
-      ''
-        sed -i '/go:/d' ui/assets.go
-      '';
+  # if using webUI build it
+  # use env because of https://github.com/NixOS/nixpkgs/issues/358844
+  env.pnpmRoot = "ui";
+  env.pnpmDeps = pnpm_9.fetchDeps {
+    inherit pname version src;
+    sourceRoot = "${src.name}/ui";
+    pnpmLock = "${src}/ui/pnpm-lock.yaml";
+    hash = "sha256-VNmCT4um2W2ii8jAm+KjQSjixYEKoZkw7CeRwErff/o=";
+  };
+  preBuild = lib.optionals enableWebui ''
+    # using sass-embedded fails at executing node_modules/sass-embedded-linux-x64/dart-sass/src/dart
+    rm -r ui/node_modules/sass-embedded ui/node_modules/.pnpm/sass-embedded*
+
+    # avoid re-running pnpm i...
+    touch ui/pnpm-lock.yaml
+
+    make ui/dist
+  '';
+  nativeBuildInputs = lib.optionals enableWebui [
+    nodejs
+    pnpm_9.configHook
+  ];
+
+  # ... or don't embed it in the server
+  postPatch = lib.optionals (!enableWebui) ''
+    sed -i '/go:/d' ui/assets.go
+  '';
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/rm/rmfakecloud/webui.nix b/pkgs/by-name/rm/rmfakecloud/webui.nix
deleted file mode 100644
index bdfa8bfc41c6..000000000000
--- a/pkgs/by-name/rm/rmfakecloud/webui.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  version,
-  src,
-  stdenv,
-  lib,
-  pnpm_9,
-  nodejs,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  inherit version src;
-
-  pname = "rmfakecloud-webui";
-
-  pnpmDeps = pnpm_9.fetchDeps {
-    inherit (finalAttrs) pname version src;
-    sourceRoot = "${finalAttrs.src.name}/ui";
-    pnpmLock = "${src}/ui/pnpm-lock.yaml";
-    hash = "sha256-VNmCT4um2W2ii8jAm+KjQSjixYEKoZkw7CeRwErff/o=";
-  };
-  pnpmRoot = "ui";
-
-  buildPhase = ''
-    cd ui
-
-    # using sass-embedded fails at executing node_modules/sass-embedded-linux-x64/dart-sass/src/dart
-    rm -r node_modules/sass-embedded node_modules/.pnpm/sass-embedded*
-
-    pnpm build
-  '';
-
-  installPhase = ''
-    cp -a dist/. $out
-  '';
-
-  nativeBuildInputs = [
-    nodejs
-    pnpm_9.configHook
-  ];
-
-  meta = with lib; {
-    description = "Only the webui files for rmfakecloud";
-    homepage = "https://ddvk.github.io/rmfakecloud/";
-    license = licenses.agpl3Only;
-  };
-})
