From: "Daniil Iaitskov" <daniil.iaitskov@soostone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: checkDependencyList' now tolerates null deps
Date: Tue, 23 Apr 2024 16:22:43 +0000
Message-ID: <306320.patch.05c1f927c632@nixpkgs.nixlore.dev>
In-Reply-To: <306320@nixpkgs.nixlore.dev>
References: <306320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306320/commits/05c1f927c632bf443a03dc6313e8f2915cc91078
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 6f0aa50e9083..2e0322970289 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -318,7 +318,7 @@ let
   checkDependencyList' = positions: name: deps:
     imap1
       (index: dep:
-        if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
+        if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then dep
         else if isList dep then checkDependencyList' ([index] ++ positions) name dep
         else throw "Dependency is not of a valid type: ${concatMapStrings (ix: "element ${toString ix} of ") ([index] ++ positions)}${name} for ${attrs.name or attrs.pname}")
       deps;
