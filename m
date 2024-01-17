From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stella: 6.7 -> 6.7.1
Date: Wed, 17 Jan 2024 01:27:45 +0000
Message-ID: <281434.patch.e676f6d49c7e@nixpkgs.nixlore.dev>
In-Reply-To: <281434@nixpkgs.nixlore.dev>
References: <281434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281434/commits/e676f6d49c7efc89b83f9a5744c0b19943535668
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now with system (non-vendored) sqlite support!
---
 pkgs/by-name/st/stella/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stella/package.nix b/pkgs/by-name/st/stella/package.nix
index 0358e8392518..f6c863bc95df 100644
--- a/pkgs/by-name/st/stella/package.nix
+++ b/pkgs/by-name/st/stella/package.nix
@@ -1,19 +1,20 @@
 { lib
 , SDL2
 , fetchFromGitHub
+, sqlite
 , pkg-config
 , stdenv
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stella";
-  version = "6.7";
+  version = "6.7.1";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
     rev = finalAttrs.version;
-    hash = "sha256-E8vbBbsVMOSY3iSSE+UCwBwmfHU7Efmre1cYlexVZ+E=";
+    hash = "sha256-4z6rFF6XqfyS9zZ4ByvTZi7cSqxpF4EcLffPbId5ppg=";
   };
 
   nativeBuildInputs = [
@@ -23,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
+    sqlite
   ];
 
   strictDeps = true;
