From: "miyu" <miyu@allthingslinux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] Solve every request: Done.
Date: Sun, 13 Oct 2024 10:21:24 +0000
Message-ID: <348231.patch.1581ca1f4f72@nixpkgs.nixlore.dev>
In-Reply-To: <348231@nixpkgs.nixlore.dev>
References: <348231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348231/commits/1581ca1f4f7287a766a9f768604dce407390f04a
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the updated default.nix inside QEMU and used nixfmt before committing this. Hope this is everything left, let me know if there's anything I messed. The example links were helpful thanks 👍
---
 pkgs/tools/nix/nixedit/default.nix | 47 +++++++++++++++++++-----------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/nix/nixedit/default.nix b/pkgs/tools/nix/nixedit/default.nix
index 3012323fbf99..0fad58da5edb 100644
--- a/pkgs/tools/nix/nixedit/default.nix
+++ b/pkgs/tools/nix/nixedit/default.nix
@@ -1,30 +1,42 @@
 {
-  pkgs ? import <nixpkgs> { },
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bash,
+  fzf,
+  jq,
+  micro,
+  git,
+  nix-tree,
+  coreutils,
+  makeWrapper,
+  dialog,
 }:
 
-pkgs.stdenv.mkDerivation {
+stdenv.mkDerivation {
   pname = "nixedit";
   version = "1.0.0";
 
-  src = pkgs.fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "fndov";
     repo = "nixedit";
-    rev = "main";
-    sha256 = "1hmda40xcqdb5akbbafyhhkhnarn677fjvd264ki5pbz71lmlbfl";
+    rev = "75e7bab546c4946cd65079fdcad8bc2ab1550b8f";
+    hash = "sha256-KpqdyE6TqDHCj2zQZw2F66ZmSI93Oy6LxmPa+DXGB1A=";
   };
 
   nativeBuildInputs = [
-    pkgs.makeWrapper
+    makeWrapper
   ];
 
   buildInputs = [
-    pkgs.bash
-    pkgs.fzf
-    pkgs.jq
-    pkgs.micro
-    pkgs.git
-    pkgs.nix-tree
-    pkgs.coreutils
+    bash
+    fzf
+    jq
+    micro
+    git
+    nix-tree
+    coreutils
+    dialog
   ];
 
   installPhase = ''
@@ -38,7 +50,7 @@ pkgs.stdenv.mkDerivation {
 
     # Wrap nixedit to include the necessary dependencies in PATH
     wrapProgram $out/bin/nixedit --prefix PATH : \
-      "${pkgs.bash}/bin:${pkgs.coreutils}/bin:${pkgs.nix-tree}/bin:${pkgs.jq}/bin:${pkgs.micro}/bin:${pkgs.git}/bin"
+      "${bash}/bin:${coreutils}/bin:${nix-tree}/bin:${jq}/bin:${micro}/bin:${git}/bin:${fzf}/bin:${dialog}/bin"
   '';
 
   doInstallCheck = true;
@@ -51,10 +63,11 @@ pkgs.stdenv.mkDerivation {
     $out/bin/nixedit --help > /dev/null
   '';
 
-  meta = with pkgs.lib; {
+  meta = {
     homepage = "https://github.com/fndov/nixedit";
     description = "A NixOS Multipurpose CLI/TUI Utility";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ miyu ];
+    license = lib.licenses.gpl3;
+    mainProgram = "nixedit";
+    maintainers = with lib.maintainers; [ miyu ];
   };
 }
