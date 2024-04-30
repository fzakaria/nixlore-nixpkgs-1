From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/gvariant: Fix error message for unsupported primitives
Date: Tue, 30 Apr 2024 22:13:15 +0000
Message-ID: <308111.patch.d248f5786017@nixpkgs.nixlore.dev>
In-Reply-To: <308111@nixpkgs.nixlore.dev>
References: <308111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308111/commits/d248f5786017607f828603866ed4cfae03614700
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, passing an integer to a setting will fail with a confusing error:

    error: cannot coerce an integer to a string
---
 lib/gvariant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/gvariant.nix b/lib/gvariant.nix
index 708213224d3e..222267f60d8e 100644
--- a/lib/gvariant.nix
+++ b/lib/gvariant.nix
@@ -71,7 +71,7 @@ rec {
     else if isGVariant v then
       v
     else
-      throw "The GVariant type of ${v} can't be inferred.";
+      throw "The GVariant type of “${builtins.typeOf v}” can't be inferred.";
 
   /* Returns the GVariant array from the given type of the elements and a Nix list.
 
