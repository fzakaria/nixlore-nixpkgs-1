From: "Daniel Poelzleithner" <poelzleithner@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclone: fix rclone cmount option
Date: Sun, 25 Aug 2024 13:31:31 +0000
Message-ID: <337243.patch.441ce8889ff4@nixpkgs.nixlore.dev>
In-Reply-To: <337243@nixpkgs.nixlore.dev>
References: <337243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337243/commits/441ce8889ff4d6d0584b25bb7b9ac265f83c0661
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rclone cmount uses cgofuse which only loads libfuse.so.2, part of fuse2
---
 pkgs/applications/networking/sync/rclone/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
index 11e24de45199..d96854981780 100644
--- a/pkgs/applications/networking/sync/rclone/default.nix
+++ b/pkgs/applications/networking/sync/rclone/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, buildGoModule, fetchFromGitHub, buildPackages, installShellFiles
 , makeWrapper
-, enableCmount ? true, fuse, fuse3, macfuse-stubs
+, enableCmount ? true, fuse2, macfuse-stubs
 , librclone
 }:
 
@@ -21,7 +21,7 @@ buildGoModule rec {
 
   outputs = [ "out" "man" ];
 
-  buildInputs = lib.optional enableCmount (if stdenv.isDarwin then macfuse-stubs else fuse);
+  buildInputs = lib.optional enableCmount (if stdenv.isDarwin then macfuse-stubs else fuse2);
   nativeBuildInputs = [ installShellFiles makeWrapper ];
 
   tags = lib.optionals enableCmount [ "cmount" ];
@@ -50,8 +50,8 @@ buildGoModule rec {
       # as the setuid wrapper is required as non-root on NixOS.
       ''
       wrapProgram $out/bin/rclone \
-        --suffix PATH : "${lib.makeBinPath [ fuse3 ] }" \
-        --prefix LD_LIBRARY_PATH : "${fuse3}/lib"
+        --suffix PATH : "${lib.makeBinPath [ fuse2 ] }" \
+        --prefix LD_LIBRARY_PATH : "${fuse2}/lib"
     '';
 
   passthru.tests = {
