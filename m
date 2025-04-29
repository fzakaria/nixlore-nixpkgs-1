From: "ccicnce113424" <30774232+ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsets: refactor mapAttrsToList
Date: Tue, 29 Apr 2025 16:19:34 +0000
Message-ID: <402855.patch.2c0885df8491@nixpkgs.nixlore.dev>
In-Reply-To: <402855@nixpkgs.nixlore.dev>
References: <402855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402855/commits/2c0885df8491248e205794024da0240cd6a8e86e
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new implementation is functionally equivalent, but simpler and slightly more efficient. It also aligns better with the name mapAttrsToList, as it is now a direct wrapper around mapAttrs.
---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 4518a94b6745..a0970fd3c5ab 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1076,7 +1076,7 @@ rec {
 
     :::
   */
-  mapAttrsToList = f: attrs: map (name: f name attrs.${name}) (attrNames attrs);
+  mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
 
   /**
     Deconstruct an attrset to a list of name-value pairs as expected by [`builtins.listToAttrs`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-listToAttrs).
