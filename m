From: "Tony Zorman" <soliditsallgood@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.libmpd: Remove unnecessary patch
Date: Wed, 03 Jul 2024 11:11:52 +0000
Message-ID: <324308.patch.fc6b91df5848@nixpkgs.nixlore.dev>
In-Reply-To: <324308@nixpkgs.nixlore.dev>
References: <324308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324308/commits/fc6b91df58485a5883d7e8cc398fa0faa551d1ba
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged in https://github.com/vimus/libmpd-haskell/pull/138
---
 .../haskell-modules/configuration-ghc-9.6.x.nix          | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 20af8f508b32..df467151596a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -144,15 +144,6 @@ self: super: {
       })
     super.ascii-numbers;
 
-  # Fix ghc-9.6.x build errors.
-  libmpd = appendPatch
-    # https://github.com/vimus/libmpd-haskell/pull/138
-    (pkgs.fetchpatch { url = "https://github.com/vimus/libmpd-haskell/compare/95d3b3bab5858d6d1f0e079d0ab7c2d182336acb...5737096a339edc265a663f51ad9d29baee262694.patch";
-                       name = "vimus-libmpd-haskell-pull-138.patch";
-                       sha256 = "sha256-CvvylXyRmoCoRJP2MzRwL0SBbrEzDGqAjXS+4LsLutQ=";
-                     })
-    super.libmpd;
-
   # Apply patch from PR with mtl-2.3 fix.
   ConfigFile = overrideCabal (drv: {
     editedCabalFile = null;
