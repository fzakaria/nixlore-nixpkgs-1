From: "Daniel Flanagan" <daniel@lyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs(lib): fix weird structures in attrsets docstrings
Date: Sat, 15 Feb 2025 05:05:38 +0000
Message-ID: <382227.patch.208049c89c44@nixpkgs.nixlore.dev>
In-Reply-To: <382227@nixpkgs.nixlore.dev>
References: <382227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382227/commits/208049c89c44392671da094529ed699a422c61d5
X-GitHub-Login: lytedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 3001e4ec93b5..180c585961d7 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -17,7 +17,7 @@ rec {
   /**
     Return an attribute from nested attribute sets.
 
-    Nix has an [attribute selection operator `. or`](https://nixos.org/manual/nix/stable/language/operators#attribute-selection) which is sufficient for such queries, as long as the number of attributes is static. For example:
+    Nix has an [attribute selection operator `.`](https://nixos.org/manual/nix/stable/language/operators#attribute-selection) which is sufficient for such queries, as long as the number of attributes is static. For example:
 
     ```nix
     (x.a.b or 6) == attrByPath ["a" "b"] 6 x
@@ -319,7 +319,7 @@ rec {
   getAttrFromPath =
     attrPath:
     set:
-    attrByPath attrPath (abort ("cannot find attribute `" + concatStringsSep "." attrPath + "'")) set;
+    attrByPath attrPath (abort ("cannot find attribute '" + concatStringsSep "." attrPath + "'")) set;
 
   /**
     Map each attribute in the given set and merge them into a new attribute set.
