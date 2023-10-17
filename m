From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.isStorePath alternative: use regex
Date: Tue, 17 Oct 2023 05:56:27 +0000
Message-ID: <261571.patch.39243b2a16a1@nixpkgs.nixlore.dev>
In-Reply-To: <261571@nixpkgs.nixlore.dev>
References: <261571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261571/commits/39243b2a16a1885338941e1c34ed9e8eecc1cb25
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> lib.isStorePath pkgs.bash
true

nix-repl> lib.isStorePath (pkgs.bash + "/something")
false
```
---
 lib/strings.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index fe1ca9efb9a7..417efcf06f11 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -993,17 +993,12 @@ rec {
        => false
   */
   isStorePath = x:
-    # Derivations can be assumed to be store paths
-    # When CA is used `toString bash` will give a path like "/1gbwc5nl0k01hg0n8ggqrgyz52babwivwyn01isd7cghw7bhd0kv"
-    if lib.isDerivation x then
-      true
+    if isStringLike x then
+      let str = toString x; in
+      substring 0 1 str == "/"
+      && (dirOf str == storeDir || builtins.match "^/[A-Za-z0-9]{52}" str != null)
     else
-      if isStringLike x then
-        let str = toString x; in
-        substring 0 1 str == "/"
-        && dirOf str == storeDir
-      else
-        false;
+      false;
 
   /* Parse a string as an int. Does not support parsing of integers with preceding zero due to
   ambiguity between zero-padded and octal numbers. See toIntBase10.
