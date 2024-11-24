From: "Daniel Firth" <dan.firth@horizon-haskell.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellModules/generic-builder.nix: add packageRepositoryUrl argument
Date: Sun, 24 Nov 2024 11:48:24 +0000
Message-ID: <358686.patch.b777e10bee64@nixpkgs.nixlore.dev>
In-Reply-To: <358686@nixpkgs.nixlore.dev>
References: <358686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358686/commits/b777e10bee644b1a10dfbbdcb8ef337cffbb2526
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 14afa3dfe6b4..4349dce7504e 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -33,7 +33,8 @@ in
 , dontStrip ? outputsJS
 , version, revision ? null
 , sha256 ? null
-, src ? fetchurl { url = "mirror://hackage/${pname}-${version}.tar.gz"; inherit sha256; }
+, packageRepositoryUrl ? "mirror://hackage"
+, src ? fetchurl { url = "${packageRepositoryUrl}/${pname}-${version}.tar.gz"; inherit sha256; }
 , sourceRoot ? null
 , setSourceRoot ? null
 , buildDepends ? [], setupHaskellDepends ? [], libraryHaskellDepends ? [], executableHaskellDepends ? []
@@ -169,7 +170,7 @@ let
 
   binDir = if enableSeparateBinOutput then "$bin/bin" else "$out/bin";
 
-  newCabalFileUrl = "mirror://hackage/${pname}-${version}/revision/${revision}.cabal";
+  newCabalFileUrl = "${packageRepositoryUrl}/${pname}-${version}/revision/${revision}.cabal";
   newCabalFile = fetchurl {
     url = newCabalFileUrl;
     sha256 = editedCabalFile;
