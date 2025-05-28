From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] mkDerivation: Call functor when __functor is passed
Date: Wed, 28 May 2025 15:09:27 +0000
Message-ID: <411760.patch.510d273b37ac@nixpkgs.nixlore.dev>
In-Reply-To: <411760@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760/commits/510d273b37ac28813b752585262dd4bae6552ded
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that no attribute value passed to mkDerivation was
allowed to be a function anyway, this does not cause any changes
for code that used the previous interpretation of __functor,
because that could wouldn't have worked anyway.

In practice, this fixes a problem when an option value from
`lib.types.functionTo` is passed as an argument here.
(`functionTo` returns a `lib.setFunctionArgs` result, which is a
__functor)
---
 pkgs/stdenv/generic/make-derivation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 499602a94448..0b775da748f9 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -24,6 +24,7 @@ let
     isAttrs
     isBool
     isDerivation
+    isFunction
     isInt
     isList
     isString
@@ -63,7 +64,7 @@ let
   */
   mkDerivation =
     fnOrAttrs:
-    if builtins.isFunction fnOrAttrs then
+    if isFunction fnOrAttrs then
       makeDerivationExtensible fnOrAttrs
     else
       makeDerivationExtensibleConst fnOrAttrs;
