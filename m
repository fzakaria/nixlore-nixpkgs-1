From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] folks: remove `--timeout-multiplier`
Date: Thu, 21 Nov 2024 03:11:39 +0000
Message-ID: <357752.patch.b24cfd292f56@nixpkgs.nixlore.dev>
In-Reply-To: <357752@nixpkgs.nixlore.dev>
References: <357752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357752/commits/b24cfd292f56c69b31673a3fe52d80c1efcb8c17
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unnecessary as of 54522e10d558fa88e032d24b426ec788d34a70ec.
---
 pkgs/by-name/fo/folks/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/fo/folks/package.nix b/pkgs/by-name/fo/folks/package.nix
index 777bef924662..ee07c5fcbf0a 100644
--- a/pkgs/by-name/fo/folks/package.nix
+++ b/pkgs/by-name/fo/folks/package.nix
@@ -90,11 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
   # occur inconsistently
   doCheck = false;
 
-  mesonCheckFlags = [
-    # Prevents e-d-s add-contacts-stress-test from timing out
-    "--timeout-multiplier" "4"
-  ];
-
   postPatch = lib.optionalString telepathySupport ''
     patchShebangs tests/tools/manager-file.py
   '';
