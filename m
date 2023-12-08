From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.sort: Make doc consistent with sortOn
Date: Fri, 08 Dec 2023 22:36:33 +0000
Message-ID: <273018.patch.905e9cd876c6@nixpkgs.nixlore.dev>
In-Reply-To: <273018@nixpkgs.nixlore.dev>
References: <273018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273018/commits/905e9cd876c6b5eb9e0413e6fe67364d3ecad0c3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 50793752a71b35bc0dab203db7d6ad18281e2e1e)
---
 lib/lists.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 83821ce75918..9397acf148fc 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -596,8 +596,11 @@ rec {
      default comparison on a function-derived property, and may be more efficient.
 
      Example:
-       sort (a: b: a < b) [ 5 3 7 ]
+       sort (p: q: p < q) [ 5 3 7 ]
        => [ 3 5 7 ]
+
+     Type:
+       sort :: (a -> a -> Bool) -> [a] -> [a]
   */
   sort = builtins.sort or (
     strictLess: list:
