From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/utils: fix stack overflow in genJqReplacementSnippet
Date: Fri, 26 Jan 2024 13:48:05 +0000
Message-ID: <284027.patch.869d9ee2f0b2@nixpkgs.nixlore.dev>
In-Reply-To: <284027@nixpkgs.nixlore.dev>
References: <284027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284027/commits/869d9ee2f0b28476af21a6c8d659fc0d4788031d
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the input contains derivations, don't attempt to recurse into them
---
 nixos/lib/utils.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index e618cf2f861a..49ba2e5c8386 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -109,6 +109,7 @@ rec {
       recurse = prefix: item:
         if item ? ${attr} then
           nameValuePair prefix item.${attr}
+        else if isDerivation item then []
         else if isAttrs item then
           map (name:
             let
