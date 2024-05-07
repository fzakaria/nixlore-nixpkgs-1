From: "Jonas Meurer" <jmpunkt@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpdocumentor: add missing build input
Date: Tue, 07 May 2024 13:02:08 +0000
Message-ID: <309827.patch.aab62ae48e8a@nixpkgs.nixlore.dev>
In-Reply-To: <309827@nixpkgs.nixlore.dev>
References: <309827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309827/commits/aab62ae48e8ad59c2b1f04cf0474a8e0625651e6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 3be507be1e2ea19b8d53450bac494e2ac30a642c
'php.buildComposerProject' does not provide the 'makeBinaryWrapper'
anymore, causing the build to fail.

(cherry picked from commit 832bb3df1c1805040f5c637413efd9a4e9fc7277)
---
 pkgs/by-name/ph/phpdocumentor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ph/phpdocumentor/package.nix b/pkgs/by-name/ph/phpdocumentor/package.nix
index 3f2002a0da4a..15b66e560b1f 100644
--- a/pkgs/by-name/ph/phpdocumentor/package.nix
+++ b/pkgs/by-name/ph/phpdocumentor/package.nix
@@ -1,6 +1,7 @@
 { lib
 , php
 , fetchFromGitHub
+, makeBinaryWrapper
 }:
 
 php.buildComposerProject (finalAttrs: {
@@ -16,6 +17,8 @@ php.buildComposerProject (finalAttrs: {
 
   vendorHash = "sha256-rsBg2EHbvYLVr6haN1brHZFVjLDaxqdkNWf0HL3Eoy0=";
 
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
   installPhase = ''
     runHook preInstall
 
