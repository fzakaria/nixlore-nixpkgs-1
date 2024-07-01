From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cc-wrapper: don't set arch for darwin x64
Date: Mon, 01 Jul 2024 00:21:36 +0000
Message-ID: <323679.patch.75520c2eb7df@nixpkgs.nixlore.dev>
In-Reply-To: <323679@nixpkgs.nixlore.dev>
References: <323679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323679/commits/75520c2eb7dfeada52930550ad0d703b75975a72
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

causes xnu build to fail because it requires headers generated using
-arch x86_32
---
 pkgs/build-support/cc-wrapper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index d842f3fc7090..1a9a36028470 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -673,7 +673,7 @@ stdenvNoCC.mkDerivation {
       done
     ''
 
-    + optionalString targetPlatform.isDarwin ''
+    + optionalString (targetPlatform.isDarwin && !targetPlatform.isx86_64) ''
         echo "-arch ${targetPlatform.darwinArch}" >> $out/nix-support/cc-cflags
     ''
 
