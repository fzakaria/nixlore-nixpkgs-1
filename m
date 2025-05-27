From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] solarus-quest-editor: enable strictDeps
Date: Tue, 27 May 2025 16:22:55 +0000
Message-ID: <411457.patch.a21e645626b9@nixpkgs.nixlore.dev>
In-Reply-To: <411457@nixpkgs.nixlore.dev>
References: <411457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411457/commits/a21e645626b90615d6869f110e2e135d02b97c14
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/so/solarus-quest-editor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/so/solarus-quest-editor/package.nix b/pkgs/by-name/so/solarus-quest-editor/package.nix
index 5606c953450c..3e7d8203a53e 100644
--- a/pkgs/by-name/so/solarus-quest-editor/package.nix
+++ b/pkgs/by-name/so/solarus-quest-editor/package.nix
@@ -17,6 +17,7 @@
   solarus,
   glm,
   qt6Packages,
+  kdePackages,
 }:
 
 let
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./qlementine-src.patch { inherit qlementine-src; })
   ];
 
+  strictDeps = true;
   nativeBuildInputs = [
     cmake
     ninja
@@ -66,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libvorbis
     solarus
     qtbase
+    kdePackages.qtsvg
     glm
   ];
 
