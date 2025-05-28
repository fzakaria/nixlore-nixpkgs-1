From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] mkDerivation: Inline makeDerivationExtensibleConst
Date: Wed, 28 May 2025 15:09:29 +0000
Message-ID: <411760.patch.7dd49427b5d4@nixpkgs.nixlore.dev>
In-Reply-To: <411760@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760/commits/7dd49427b5d42bbba33063ec5b9ed633f196a646
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index fda9158ff179..5998625c7be1 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -67,7 +67,7 @@ let
     if isFunction fnOrAttrs then
       makeDerivationExtensible fnOrAttrs
     else
-      makeDerivationExtensibleConst fnOrAttrs;
+      makeDerivationExtensible (_: fnOrAttrs);
 
   checkMeta = import ./check-meta.nix {
     inherit lib config;
@@ -136,8 +136,6 @@ let
     in
     finalPackage;
 
-  makeDerivationExtensibleConst = attrs: makeDerivationExtensible (_: attrs);
-
   knownHardeningFlags = [
     "bindnow"
     "format"
