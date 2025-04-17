From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/61] rPackages.bandle: fix build
Date: Thu, 17 Apr 2025 00:50:10 +0000
Message-ID: <399350.patch.efcd75030648@nixpkgs.nixlore.dev>
In-Reply-To: <399350@nixpkgs.nixlore.dev>
References: <399350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399350/commits/efcd75030648116bcb84a2ca90f4b6a6e5e5baf8
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

revert unneeded backport fix
---
 pkgs/development/r-modules/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0874de40781b..d8773979e01f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1900,14 +1900,6 @@ let
       postPatch = "patchShebangs configure";
     });
 
-    bandle = old.bandle.overrideAttrs (attrs: {
-      postPatch = ''
-        # https://code.bioconductor.org/browse/bandle/commit/e8f7aaa29c1ba772cee5d51e09b1f500bfee44b8
-        substituteInPlace "src/Makevars" \
-          --replace-fail "CXX_STD = CXX11" "CXX_STD = CXX14"
-      '';
-    });
-
     graper = old.graper.overrideAttrs (attrs: {
       postPatch = ''
         substituteInPlace "src/Makevars" \
