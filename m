From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/strings: add isStorePathPrefix function
Date: Thu, 13 Mar 2025 17:24:15 +0000
Message-ID: <389561.patch.fad47bf69f94@nixpkgs.nixlore.dev>
In-Reply-To: <389561@nixpkgs.nixlore.dev>
References: <389561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389561/commits/fad47bf69f9445f0105617431fe9dacd5f16243d
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix    |  2 +-
 lib/strings.nix    | 45 +++++++++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 44 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 90 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index e69a1cc3860c..2c6fff4cb84b 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -138,7 +138,7 @@ let
       makeLibraryPath makeIncludePath makeBinPath optionalString
       hasInfix hasPrefix hasSuffix stringToCharacters stringAsChars escape
       escapeShellArg escapeShellArgs
-      isStorePath isStringLike
+      isStorePath isStorePathPrefix isStringLike
       isValidPosixName toShellVar toShellVars trim trimWith
       escapeRegex escapeURL escapeXML replaceChars lowerChars
       upperChars toLower toUpper toSentenceCase addContextFrom splitString
diff --git a/lib/strings.nix b/lib/strings.nix
index 7ee459f5b443..7b0f0dafa536 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -2444,6 +2444,51 @@ rec {
     else
       false;
 
+  /**
+    Check whether a value `x` is a store path prefix.
+
+
+    # Inputs
+
+    `x`
+    : 1\. Function argument
+
+    # Type
+
+    ```
+    isStorePath :: a -> bool
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.strings.isStorePathPrefix` usage example
+
+    ```nix
+    isStorePath "/nix/store/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11/bin/python"
+    => true
+    isStorePath "/nix/store/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11"
+    => true
+    isStorePath pkgs.python
+    => true
+    isStorePath [] || isStorePath 42 || isStorePath {} || …
+    => false
+    ```
+
+    :::
+  */
+  isStorePathPrefix = x:
+    if isStringLike x then
+      let str = toString x; in
+        # The second branch of this regular expression matches content‐
+        # addressed derivations, which _currently_ do not have a store
+        # directory prefix.
+        # This is a workaround for https://github.com/NixOS/nix/issues/12361
+        # which was needed during the experimental phase of ca-derivations and
+        # should be removed once the issue has been resolved.
+        builtins.match "(${escapeRegex storeDir}|/[0-9a-z]{52})/[^.].*" str != null
+    else
+      false;
+
   /**
     Parse a string as an int. Does not support parsing of integers with preceding zero due to
     ambiguity between zero-padded and octal numbers. See toIntBase10.
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index fde2d44e3efe..6a350728cc27 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -69,6 +69,7 @@ let
     id
     ifilter0
     isStorePath
+    isStorePathPrefix
     lazyDerivation
     length
     lists
@@ -576,6 +577,49 @@ runTests {
     };
   };
 
+  testIsStorePathPrefix = {
+    expr =
+      let goodPath =
+            "${builtins.storeDir}/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11";
+          goodCAPath = "/1121rp0gvr1qya7hvy925g5kjwg66acz6sn1ra1hca09f1z5dsab";
+      in {
+        storePath = isStorePathPrefix goodPath;
+        storePathDerivation = isStorePathPrefix (import ../.. { system = "x86_64-linux"; }).hello;
+        storePathAppendix = isStorePathPrefix
+          "${goodPath}/bin/python";
+        nonAbsolute = isStorePathPrefix (concatStrings (tail (stringToCharacters goodPath)));
+        asPath = isStorePathPrefix (/. + goodPath);
+        otherPath = isStorePathPrefix "/something/else";
+
+        caPath = isStorePathPrefix goodCAPath;
+        caPathAppendix = isStorePathPrefix
+          "${goodCAPath}/bin/python";
+        caAsPath = isStorePathPrefix (/. + goodCAPath);
+
+        otherVals = {
+          attrset = isStorePathPrefix {};
+          list = isStorePathPrefix [];
+          int = isStorePathPrefix 42;
+        };
+      };
+    expected = {
+      storePath = true;
+      storePathDerivation = true;
+      storePathAppendix = true;
+      nonAbsolute = false;
+      asPath = true;
+      caPath = true;
+      caPathAppendix = true;
+      caAsPath = true;
+      otherPath = false;
+      otherVals = {
+        attrset = false;
+        list = false;
+        int = false;
+      };
+    };
+  };
+
   testEscapeXML = {
     expr = escapeXML ''"test" 'test' < & >'';
     expected = "&quot;test&quot; &apos;test&apos; &lt; &amp; &gt;";
