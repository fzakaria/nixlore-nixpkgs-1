From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] types.anything: fix merge for stringCoercibleSet
Date: Sat, 21 Oct 2023 16:19:53 +0000
Message-ID: <262570.patch.21a4ab37f6f0@nixpkgs.nixlore.dev>
In-Reply-To: <262570@nixpkgs.nixlore.dev>
References: <262570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262570/commits/21a4ab37f6f02cdb3b7e4b9c7c359e147ab92825
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 5ffbecda5db3..c3866345d162 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -249,7 +249,7 @@ rec {
               then throw "The option `${showOption loc}' has conflicting definitions, in ${showFiles (getFiles defs)}."
               else (listOf anything).merge;
             # This is the type of packages, only accept a single definition
-            stringCoercibleSet = mergeOneOption;
+            stringCoercibleSet = mergeEqualOption;
             lambda = loc: defs: arg: anything.merge
               (loc ++ [ "<function body>" ])
               (map (def: {
