From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.sort: Make doc consistent with sortOn
Date: Thu, 07 Dec 2023 19:26:49 +0000
Message-ID: <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
In-Reply-To: <272744@nixpkgs.nixlore.dev>
References: <272744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272744/commits/50793752a71b35bc0dab203db7d6ad18281e2e1e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
