From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape: fix gobjectptr compile error
Date: Sun, 22 Dec 2024 20:28:25 +0000
Message-ID: <367443.patch.52cb3dc4f9e5@nixpkgs.nixlore.dev>
In-Reply-To: <367443@nixpkgs.nixlore.dev>
References: <367443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367443/commits/52cb3dc4f9e55c24f4655ff1015b6d6ee495b4b3
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes compile error due to a typo in gobjectptr member function

https://gitlab.com/inkscape/inkscape/-/commit/eb6dadcf1a5c660167ba43f3606c8e7cc6529787
---
 pkgs/applications/graphics/inkscape/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 566b92eda2d0..b1c8f5a9ea09 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -6,6 +6,7 @@
 , callPackage
 , cmake
 , desktopToDarwinBundle
+, fetchpatch
 , fetchurl
 , fd
 , gettext
@@ -85,6 +86,12 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   patches = [
+    (fetchpatch {
+      # fix typo in gobjectptr member function. remove on update
+      name = "gobjectptr-fix-member-name.patch";
+      url = "https://gitlab.com/inkscape/inkscape/-/commit/eb6dadcf1a5c660167ba43f3606c8e7cc6529787.patch";
+      hash = "sha256-FvbJV/YrBwhHg0kFdbhyd/Y9g7YV2nPIrRqZt7yJ50Q=";
+    })
     (substituteAll {
       src = ./fix-python-paths.patch;
       # Python is used at run-time to execute scripts,
