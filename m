From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.customisation: Refactor nested set access & avoid some allocations
Date: Mon, 27 Nov 2023 08:08:43 +0000
Message-ID: <270299.c1827329041@nixpkgs.nixlore.dev>
In-Reply-To: <270299@nixpkgs.nixlore.dev>
References: <270299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270299#issuecomment-1827329041
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally had a third commit on top of this PR that looked like:
``` diff
From ee5b0e7be869b4b23623591d324931b542883231 Mon Sep 17 00:00:00 2001
From: adisbladis <adisbladis@gmail.com>
Date: Mon, 27 Nov 2023 12:35:13 +1300
Subject: [PATCH] lib.customisation: Avoid allocating intermediate lists/attrs

---
 lib/customisation.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index dec1ab9f4faa..d13a7c873e0a 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -161,10 +161,15 @@ rec {
       # a list of argument names that the function requires, but
       # wouldn't be passed to it
       missingArgs =
-        # Filter out arguments that have a default value
-        (filterAttrs (name: value: ! value)
-        # Filter out arguments that would be passed
-        (removeAttrs fargs (attrNames allArgs)));
+        filterAttrs
+        (
+          name: value:
+          # Filter out arguments that would be passed
+          ! allArgs ? ${name}
+          # Filter out arguments that have a default value
+          && ! value
+        )
+        fargs;
 
       # Get a list of suggested argument names for a given missing one
       getSuggestions = arg: pipe (autoArgs // args) [
-- 
2.42.0
```
but that generated a slowdown because of the extra `filterAttrs` iteration.
In this case it is actually faster to chain a `removeAttrs` & `filterAttrs` together.
