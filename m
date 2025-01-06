From: "Guilherme Ananias" <iamguilhermeananias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] calibre: run nixfmt for related files
Date: Mon, 06 Jan 2025 13:29:38 +0000
Message-ID: <371442.patch.59c2a9b7b7b2@nixpkgs.nixlore.dev>
In-Reply-To: <371442@nixpkgs.nixlore.dev>
References: <371442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371442/commits/59c2a9b7b7b2d6337d08ea98319c6eed74ca4dde
X-GitHub-Login: noghartt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/darwin.nix  | 7 +++++--
 pkgs/by-name/ca/calibre/package.nix | 7 +++++--
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/darwin.nix b/pkgs/by-name/ca/calibre/darwin.nix
index 139d64fa240a..873a54242684 100644
--- a/pkgs/by-name/ca/calibre/darwin.nix
+++ b/pkgs/by-name/ca/calibre/darwin.nix
@@ -4,7 +4,7 @@
   meta,
   stdenv,
   fetchurl,
-  _7zz
+  _7zz,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +23,10 @@ stdenv.mkDerivation rec {
   dontBuild = true;
   dontFixup = true; # breaks notarization
 
-  phases = [ "unpackPhase" "installPhase" ];
+  phases = [
+    "unpackPhase"
+    "installPhase"
+  ];
 
   unpackPhase = ''
     7zz x -snld $src
diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index d72d3537db31..774044dbc786 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   callPackage,
-  unrarSupport ? false
+  unrarSupport ? false,
 }:
 
 let
@@ -21,7 +21,10 @@ let
     '';
     changelog = "https://github.com/kovidgoyal/calibre/releases/tag/v${version}";
     license = if unrarSupport then licenses.unfreeRedistributable else licenses.gpl3Plus;
-    maintainers = with maintainers; [ pSub noghartt ];
+    maintainers = with maintainers; [
+      pSub
+      noghartt
+    ];
     platforms = platforms.unix ++ platforms.darwin;
   };
 in
