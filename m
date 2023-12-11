From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.isConvertibleToString: Statically compute types list
Date: Mon, 11 Dec 2023 03:43:11 +0000
Message-ID: <273473.patch.a128a3f234af@nixpkgs.nixlore.dev>
In-Reply-To: <273473@nixpkgs.nixlore.dev>
References: <273473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273473/commits/a128a3f234afb3d0a1d67b8b36e93cc629d0186d
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 3403f9f32bb6..0e357daf8d9b 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -977,9 +977,11 @@ rec {
      Many types of value are coercible to string this way, including int, float,
      null, bool, list of similarly coercible values.
   */
-  isConvertibleWithToString = x:
+  isConvertibleWithToString = let
+    types = [ "null" "int" "float" "bool" ];
+  in x:
     isStringLike x ||
-    elem (typeOf x) [ "null" "int" "float" "bool" ] ||
+    elem (typeOf x) types ||
     (isList x && lib.all isConvertibleWithToString x);
 
   /* Check whether a value can be coerced to a string.
