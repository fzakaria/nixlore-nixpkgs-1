From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: CA fixes
Date: Tue, 17 Oct 2023 05:56:26 +0000
Message-ID: <261571.patch.7fdddacda8b9@nixpkgs.nixlore.dev>
In-Reply-To: <261571@nixpkgs.nixlore.dev>
References: <261571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261571/commits/7fdddacda8b925c8014b8721cdf3459ecd407d46
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
nix-repl> pkgs = import ./. { config = { contentAddressedByDefault = true; }; }

nix-repl> toString pkgs.busybox
"/083nm0nmzng04dzx05w8zbc4ha70674wc1slfbk09ng69a28fgg2"
```

`iso.nix`

```
{ config, pkgs, ... }:
{
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix>
  ];
  # This breaks the build:
  nixpkgs.config.contentAddressedByDefault = true;
}
```

```
nix repl -I nixos-config=iso.nix --file ./nixos/.
nix-repl> config.system.extraDependencies
  error: A definition for option `system.extraDependencies."[definition 1-entry 1]"' is not of type `path in the Nix store'. Definition values:
       - In `/nix/store/m90lvfa50gc7s1ysa9zzx2drdm10pmyc-source/nixos/modules/profiles/installation-device.nix': <derivation stdenv-linux>
```
---
 lib/strings.nix | 15 ++++++++++-----
 lib/types.nix   |  2 +-
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 628669d86bbd..fe1ca9efb9a7 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -993,12 +993,17 @@ rec {
        => false
   */
   isStorePath = x:
-    if isStringLike x then
-      let str = toString x; in
-      substring 0 1 str == "/"
-      && dirOf str == storeDir
+    # Derivations can be assumed to be store paths
+    # When CA is used `toString bash` will give a path like "/1gbwc5nl0k01hg0n8ggqrgyz52babwivwyn01isd7cghw7bhd0kv"
+    if lib.isDerivation x then
+      true
     else
-      false;
+      if isStringLike x then
+        let str = toString x; in
+        substring 0 1 str == "/"
+        && dirOf str == storeDir
+      else
+        false;
 
   /* Parse a string as an int. Does not support parsing of integers with preceding zero due to
   ambiguity between zero-padded and octal numbers. See toIntBase10.
diff --git a/lib/types.nix b/lib/types.nix
index 5ffbecda5db3..07c66e986958 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -498,7 +498,7 @@ rec {
       name = "pathInStore";
       description = "path in the Nix store";
       descriptionClass = "noun";
-      check = x: isStringLike x && builtins.match "${builtins.storeDir}/[^.].*" (toString x) != null;
+      check = x: (isStringLike x && builtins.match "${builtins.storeDir}/[^.].*" (toString x) != null) || lib.isDerivation x;
       merge = mergeEqualOption;
     };
 
