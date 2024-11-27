From: "Jennifer Graul" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zammad: format with nixfmt-rfc-style
Date: Wed, 27 Nov 2024 08:48:44 +0000
Message-ID: <359530.patch.07d95b3be7b2@nixpkgs.nixlore.dev>
In-Reply-To: <359530@nixpkgs.nixlore.dev>
References: <359530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359530/commits/07d95b3be7b209932d9ccf643af38c2fee2f6ee4
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zammad/package.nix | 65 +++++++++++++++++++-----------
 pkgs/by-name/za/zammad/update.nix  | 21 +++++-----
 2 files changed, 52 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 45a450653f12..bf22b4b631cd 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -1,22 +1,23 @@
-{ stdenvNoCC
-, lib
-, nixosTests
-, fetchFromGitHub
-, applyPatches
-, bundlerEnv
-, defaultGemConfig
-, callPackage
-, procps
-, ruby
-, postgresql
-, imlib2
-, jq
-, moreutils
-, nodejs
-, pnpm
-, cacert
-, redis
-, dataDir ? "/var/lib/zammad"
+{
+  stdenvNoCC,
+  lib,
+  nixosTests,
+  fetchFromGitHub,
+  applyPatches,
+  bundlerEnv,
+  defaultGemConfig,
+  callPackage,
+  procps,
+  ruby,
+  postgresql,
+  imlib2,
+  jq,
+  moreutils,
+  nodejs,
+  pnpm,
+  cacert,
+  redis,
+  dataDir ? "/var/lib/zammad",
 }:
 
 let
@@ -61,7 +62,10 @@ let
         buildFlags = [ "--with-pg-config=${lib.getDev postgresql}/bin/pg_config" ];
       };
       rszr = attrs: {
-        buildInputs = [ imlib2 imlib2.dev ];
+        buildInputs = [
+          imlib2
+          imlib2.dev
+        ];
         buildFlags = [ "--without-imlib2-config" ];
       };
       mini_racer = attrs: {
@@ -136,15 +140,28 @@ stdenvNoCC.mkDerivation {
 
   passthru = {
     inherit rubyEnv;
-    updateScript = [ "${callPackage ./update.nix {}}/bin/update.sh" pname (toString ./.) ];
-    tests = { inherit (nixosTests) zammad; };
+    updateScript = [
+      "${callPackage ./update.nix { }}/bin/update.sh"
+      pname
+      (toString ./.)
+    ];
+    tests = {
+      inherit (nixosTests) zammad;
+    };
   };
 
   meta = with lib; {
     description = "Zammad, a web-based, open source user support/ticketing solution";
     homepage = "https://zammad.org";
     license = licenses.agpl3Plus;
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
-    maintainers = with maintainers; [ n0emis taeer netali ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with maintainers; [
+      n0emis
+      taeer
+      netali
+    ];
   };
 }
diff --git a/pkgs/by-name/za/zammad/update.nix b/pkgs/by-name/za/zammad/update.nix
index ae11e20f0757..b6c0771596b6 100644
--- a/pkgs/by-name/za/zammad/update.nix
+++ b/pkgs/by-name/za/zammad/update.nix
@@ -1,13 +1,14 @@
-{ stdenvNoCC
-, lib
-, makeWrapper
-, bundix
-, common-updater-scripts
-, xidel
-, jq
-, nix-prefetch-github
-, yarn
-, yarn2nix
+{
+  stdenvNoCC,
+  lib,
+  makeWrapper,
+  bundix,
+  common-updater-scripts,
+  xidel,
+  jq,
+  nix-prefetch-github,
+  yarn,
+  yarn2nix,
 }:
 
 stdenvNoCC.mkDerivation rec {
