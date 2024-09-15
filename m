From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] lib.fetchers.normalizeHash: replace `""` with `lib.fake*`
Date: Sun, 15 Sep 2024 13:40:15 +0000
Message-ID: <342072.patch.4c991b74d39a@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072/commits/4c991b74d39a470111d8c73f82c5b60476eabed5
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index 07ed09669c7c..0cb96c5b310d 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -5,6 +5,12 @@ let
       hNames = [ "hash" ] ++ hashTypes;
       hAttrs = lib.genAttrs hNames (lib.const {});
   };
+
+  fakeH = {
+    hash = lib.fakeHash;
+    sha256 = lib.fakeSha256;
+    sha512 = lib.fakeSha512;
+  };
 in rec {
 
   proxyImpureEnvVars = [
@@ -23,12 +29,15 @@ in rec {
     Converts an attrset containing one of `hash`, `sha256` or `sha512`,
     into one containing `outputHash{,Algo}` as accepted by `mkDerivation`.
 
+    An appropriate “fake hash” is substituted when the hash value is `""`,
+    as is the [convention for fetchers](#sec-pkgs-fetchers-updating-source-hashes-fakehash-method).
+
     All other attributes in the set remain as-is.
 
     # Example
 
     ```nix
-    normalizeHash { } { hash = lib.fakeHash; foo = "bar"; }
+    normalizeHash { } { hash = ""; foo = "bar"; }
     =>
     {
       outputHash = lib.fakeHash;
@@ -95,8 +104,12 @@ in rec {
             ;
           in
             removeAttrs args hNames // (optionalAttrs (h != null) {
-              outputHash = h.value;
               outputHashAlgo = if h.name == "hash" then null else h.name;
+              outputHash =
+                if h.value == "" then
+                  fakeH.${h.name} or (throw "no “fake hash” defined for ${h.name}")
+                else
+                  h.value;
             })
   ;
 
