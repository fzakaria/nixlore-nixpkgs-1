From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib: init lib.fallback
Date: Sun, 09 Feb 2025 11:27:49 +0000
Message-ID: <380605.patch.570b11e1d2f7@nixpkgs.nixlore.dev>
In-Reply-To: <380605@nixpkgs.nixlore.dev>
References: <380605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380605/commits/570b11e1d2f74f2b42373cca9d7417c15fe43e89
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes 'a.b or fallback' doesn't work out
---
 lib/trivial.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index d3ed7d9eda9e..832ef23642ab 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -1208,4 +1208,19 @@ in {
       assert (base >= 2);
       assert (i >= 0);
       lib.reverseList (go i);
+
+  /**
+    Returns the first argument if it is truthy, otherwise the second argument.
+
+    Truthiness is determined by the following rules:
+    - Booleans: `true` is truthy, `false` is falsy.
+    - Lists: Any non-empty list is truthy, the empty list is falsy.
+    - Sets: Any non-empty set is truthy, the empty set is falsy.
+    - Strings: Any non-empty string is truthy, the empty string is falsy.
+    - null: is falsy.
+  */
+  fallback = a: b:
+    if a == [] || a == null || a == {} || a == "" || a == false
+    then b
+    else a;
 }
