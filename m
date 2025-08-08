From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Fri, 08 Aug 2025 11:46:31 +0000
Message-ID: <425216.c3167596523@nixpkgs.nixlore.dev>
In-Reply-To: <425216@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#issuecomment-3167596523
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, `nix-eval-jobs` is slow because it writes derivations to disk. But we don't need that to get a maintainer map.

I experimented with the following patch:

```diff
diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index e1ee81dc258c..dc9516efeeee 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -28,6 +28,7 @@ let
     hydraJob
     id
     isDerivation
+    isList
     lists
     maintainers
     mapAttrs
@@ -163,7 +164,8 @@ let
 
   # Generate attributes for all systems matching at least one of the given
   # patterns
-  forMatchingSystems = metaPatterns: genAttrs (supportedMatches metaPatterns);
+  forMatchingSystems =
+    metaPatterns: f: (genAttrs (supportedMatches metaPatterns) f) // { recurseForDerivations = true; };
 
   /*
     Build a package on the given set of platforms.  The function `f'
@@ -193,7 +195,11 @@ let
   _mapTestOnHelper =
     f: crossSystem:
     mapAttrsRecursive (
-      path: metaPatterns: testOnCross crossSystem metaPatterns (pkgs: f (getAttrFromPath path pkgs))
+      path: metaPatterns:
+      if isList metaPatterns then
+        testOnCross crossSystem metaPatterns (pkgs: f (getAttrFromPath path pkgs))
+      else
+        metaPatterns
     );
 
   /*
@@ -207,8 +213,8 @@ let
 
   # Recursive for packages and apply a function to them
   recursiveMapPackages =
-    f:
-    mapAttrs (
+    f: pkgs:
+    (mapAttrs (
       name: value:
       if isDerivation value then
         f value
@@ -216,7 +222,10 @@ let
         recursiveMapPackages f value
       else
         [ ]
-    );
+    ) pkgs)
+    // {
+      recurseForDerivations = true;
+    };
 
   # Gets the list of Hydra platforms for a derivation
   getPlatforms =
```

Aka, I'm fixing the broken `recurseForDerivations` attributes on the result of `release-haskell.nix`. They come back as `{ }` empty attrsets before, which breaks `nix-env -qa`.

With this change, I can do this:

```
nix-env -f pkgs/top-level/release-haskell.nix -qa --meta --json
```

I get a map of all maintainers in slightly different format than with nix-eval-jobs - but much faster. It runs in 50 seconds for me, compared to 6+ minutes for nix-eval-jobs.

The format is like this:

```
{
  "agda.aarch64-darwin": {
    "meta": {
...
      "maintainers": [
        {
          "email": "iblech@speicherleck.de",
          "github": "iblech",
          "githubId": 3661115,
          "name": "Ingo Blechschmidt"
        },
        {
          "email": "n@monade.li",
          "github": "ncfavier",
          "githubId": 4323933,
          "keys": [
            {
              "fingerprint": "F3EB 4BBB 4E71 99BC 299C  D4E9 95AF CE82 1190 8325"
            }
          ],
          "matrix": "@ncfavier:matrix.org",
          "name": "Naïm Favier"
        },
        {
          "email": "programming@manuelbaerenz.de",
          "github": "turion",
          "githubId": 303489,
          "name": "Manuel Bärenz"
        }
      ],
...
    },
    "name": "agdaWithPackages-2.8.0",
...
    "pname": "agdaWithPackages",
    "system": "aarch64-darwin",
    "version": "2.8.0"
  },
...
```

Aka the attr path is now the key of a bigger json object instead of in `attr: ...` of each individual object.

Since we're not streaming the read of the json anyway, the format might not matter (?).

Also, packages with errors (unavailable) are already filtered out by nix-env.

---

Would hydra be OK with these added `recurseForDerivations` booleans?
