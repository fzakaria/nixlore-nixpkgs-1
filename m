From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] darwin.stdenv: add file to early stdenv stages
Date: Thu, 07 Nov 2024 10:45:29 +0000
Message-ID: <354201.patch.0fc9787683e6@nixpkgs.nixlore.dev>
In-Reply-To: <354201@nixpkgs.nixlore.dev>
References: <354201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354201/commits/0fc9787683e6fef5eaf1b6de5f1f2592c2ab0b19
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

file is part of the final stdenv and llvm_19 requires it for tests. add
file to the path to the early stage stdenv's for the upcoming switch to
llvm_19
---
 pkgs/stdenv/darwin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 60eca7f72de8..35ad94c41633 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -191,6 +191,7 @@ let
         shell = bash + "/bin/bash";
         initialPath = [
           bash
+          prevStage.file
           bootstrapTools
         ];
 
@@ -370,6 +371,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
       ld64 = null;
 
       coreutils = null;
+      file = null;
       gnugrep = null;
 
       pbzx = null;
@@ -416,6 +418,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 
         coreutils = bootstrapTools;
         cpio = bootstrapTools;
+        file = null;
         gnugrep = bootstrapTools;
         pbzx = bootstrapTools;
 
