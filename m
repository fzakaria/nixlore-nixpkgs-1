From: "totaltaxamount" <shieldscoen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] formatting
Date: Sun, 29 Dec 2024 03:54:55 +0000
Message-ID: <368989.patch.cc137252a79f@nixpkgs.nixlore.dev>
In-Reply-To: <368989@nixpkgs.nixlore.dev>
References: <368989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368989/commits/cc137252a79faa67b899ee323446a4f3dd022c42
X-GitHub-Login: TotalTaxAmount
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 12 +++----
 .../no/noita_entalged_worlds/package.nix      | 34 +++++--------------
 2 files changed, 14 insertions(+), 32 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9cb36a35de88..aedde13b0567 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23048,18 +23048,18 @@
     githubId = 70387628;
     name = "Basil Keeler";
   };
-  totoroot = {
-    name = "Matthias Thym";
-    email = "git@thym.at";
-    github = "totoroot";
-    githubId = 39650930;
-  };
   totaltax = {
     name = "Coen Shields";
     email = "shieldscoen@gmail.com";
     github = "TotalTaxAmount";
     githubId = 64336456;
   };
+  totoroot = {
+    name = "Matthias Thym";
+    email = "git@thym.at";
+    github = "totoroot";
+    githubId = 39650930;
+  };
   ToxicFrog = {
     email = "toxicfrog@ancilla.ca";
     github = "ToxicFrog";
diff --git a/pkgs/by-name/no/noita_entalged_worlds/package.nix b/pkgs/by-name/no/noita_entalged_worlds/package.nix
index aa71d788474a..e70e41b9f6df 100644
--- a/pkgs/by-name/no/noita_entalged_worlds/package.nix
+++ b/pkgs/by-name/no/noita_entalged_worlds/package.nix
@@ -1,12 +1,4 @@
-{
-  rustPlatform,
-  fetchFromGitHub,
-  libxcb,
-  python3,
-  makeWrapper,
-  steam-run,
-  lib
-}:
+{ rustPlatform, fetchFromGitHub, libxcb, python3, makeWrapper, steam-run, lib }:
 
 rustPlatform.buildRustPackage rec {
   pname = "noita_entangled_worlds";
@@ -21,21 +13,13 @@ rustPlatform.buildRustPackage rec {
 
   sourceRoot = "${src.name}/noita-proxy";
 
-  cargoLock = {
-    lockFile = ./Cargo.lock;
-  };
+  cargoLock = { lockFile = ./Cargo.lock; };
 
   patches = [ ./00-save-location.patch ];
 
-  buildInputs = [
-    libxcb
-    steam-run
-  ];
+  buildInputs = [ libxcb steam-run ];
 
-  nativeBuildInputs = [
-    python3
-    makeWrapper
-  ];
+  nativeBuildInputs = [ python3 makeWrapper ];
 
   doCheck = false;
 
@@ -48,14 +32,12 @@ rustPlatform.buildRustPackage rec {
       --add-flags "$out/bin/.noita-proxy-unwrapped"
   '';
 
-    meta = {
-    changelog = "https://github.com/IntQuant/noita_entangled_worlds/releases/tag/v${version}";
+  meta = {
+    changelog =
+      "https://github.com/IntQuant/noita_entangled_worlds/releases/tag/v${version}";
     description = "True coop multiplayer mod for Noita";
     homepage = "https://github.com/IntQuant/noita_entangled_worlds";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
+    license = with lib.licenses; [ asl20 mit ];
     maintainers = with lib.maintainers; [ totaltax ];
     platforms = lib.platforms.linux;
     mainProgram = "noita-proxy";
