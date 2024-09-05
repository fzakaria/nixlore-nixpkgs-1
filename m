From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu: 2407 -> 2409
Date: Thu, 05 Sep 2024 09:58:38 +0000
Message-ID: <339762.patch.288c1b49af4b@nixpkgs.nixlore.dev>
In-Reply-To: <339762@nixpkgs.nixlore.dev>
References: <339762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339762/commits/288c1b49af4bc3ef3cdcfe2edd22406f5c05a8c2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dolphin-emu/dolphin/compare/refs/tags/2407...2409
---
 pkgs/applications/emulators/dolphin-emu/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/dolphin-emu/default.nix b/pkgs/applications/emulators/dolphin-emu/default.nix
index 3ba6288a9887..123ca313ec85 100644
--- a/pkgs/applications/emulators/dolphin-emu/default.nix
+++ b/pkgs/applications/emulators/dolphin-emu/default.nix
@@ -50,17 +50,18 @@
 , moltenvk
 , OpenGL
 , VideoToolbox
+, xcbuild
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dolphin-emu";
-  version = "2407";
+  version = "2409";
 
   src = fetchFromGitHub {
     owner = "dolphin-emu";
     repo = "dolphin";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-8W4KyIj+rhDkWnQogjpzlEJVo3HJenfpWKimSyMGN7c=";
+    hash = "sha256-x4ZtV/5bwUjcmdYneG7n7uFVyPmYj0sD8TXEqsqbUFU=";
     fetchSubmodules = true;
   };
 
@@ -70,6 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     wrapQtAppsHook
+  ] ++ lib.optionals stdenv.isDarwin [
+    xcbuild # for plutil
   ];
 
   buildInputs = [
