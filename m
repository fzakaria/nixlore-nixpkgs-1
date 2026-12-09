From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/35] cosmic-settings: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:43 +0000
Message-ID: <599787.patch.bc8e80736826@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/bc8e80736826ebd39dbf293c7acd88ce2fe80485
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112043.tozydBYus1ISW2bLqNBKQVyy1OIDbq2Y9lLNs_Op7jc@z>

Diff: https://github.com/pop-os/cosmic-settings/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit 7f0a04b383978346a9295832b5529b37d36ece60)
---
 pkgs/by-name/co/cosmic-settings/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
index 1c28dd98ece8..f98930dbc56d 100644
--- a/pkgs/by-name/co/cosmic-settings/package.nix
+++ b/pkgs/by-name/co/cosmic-settings/package.nix
@@ -20,6 +20,7 @@
   desktop-file-utils,
   cosmic-randr,
   xkeyboard_config,
+  zstd,
   nix-update-script,
   nixosTests,
 }:
@@ -30,33 +31,28 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-settings";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-settings";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-+XUqK6RbPZUPFQpPgnrIkPXD5lgJmoNmA3N2aYz9u0s=";
+    hash = "sha256-Jzm/TNX+zmX0+iYclDWtMSUoOQLhMbEObn969I45xRM=";
   };
 
-  cargoHash = "sha256-2jr8cLGIkaGgHcnwV7ytiabBtoXBR4BnP6Td60q1cvc=";
+  cargoHash = "sha256-mLCI1n34nwshhXqMn3ui3+LIEG3r1LPBsOcicbi44BU=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
 
   nativeBuildInputs = [
-    cmake
     just
     libcosmicAppHook'
     pkg-config
-    rustPlatform.bindgenHook
   ];
 
   buildInputs = [
-    expat
-    fontconfig
-    freetype
     libinput
     pipewire
     pulseaudio
@@ -64,6 +60,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dav1d
     pciutils
     desktop-file-utils
+    zstd
   ];
 
   dontUseJustBuild = true;
