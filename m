From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal: don't reference unused umockdev
Date: Wed, 07 May 2025 15:44:41 +0000
Message-ID: <404956.patch.335f714104fd@nixpkgs.nixlore.dev>
In-Reply-To: <404956@nixpkgs.nixlore.dev>
References: <404956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404956/commits/335f714104fddaf61a8e839925e5805d01d150a6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The preCheck string always ends up in the derivation, even if doCheck
is false.  To avoid an unnecessary umockdev reference, make it
conditional on whether it will actually be used.
---
 pkgs/development/libraries/xdg-desktop-portal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index 7d98544f4cb6..96cca8a71268 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs tests/run-test.sh
   '';
 
-  preCheck = ''
+  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck ''
     # For test_trash_file
     export HOME=$(mktemp -d)
 
