From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/types: DRYer implementation of `isInStore` in `pathWith`
Date: Sat, 15 Feb 2025 03:46:21 +0000
Message-ID: <382217.patch.ce402ec8c544@nixpkgs.nixlore.dev>
In-Reply-To: <382217@nixpkgs.nixlore.dev>
References: <382217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382217/commits/ce402ec8c544934a1080cf43e34423cb49b0ca4f
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on `pathWith`, I stumbled across our
`lib.path.hasStorePathPrefix` helper. I figured it would be nice to
reuse it here.
---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 3b1799486b80..cff0043507c9 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -596,7 +596,7 @@ rec {
 
         check = x:
           let
-            isInStore = builtins.match "${builtins.storeDir}/[^.].*" (toString x) != null;
+            isInStore = lib.path.hasStorePathPrefix (/. + x);
             isAbsolute = builtins.substring 0 1 (toString x) == "/";
           in
             isStringLike x && (inStore == null || inStore == isInStore) && (absolute == null || absolute == isAbsolute);
