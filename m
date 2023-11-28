From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fetchpatch: Move static list into a higher scope
Date: Tue, 28 Nov 2023 23:59:53 +0000
Message-ID: <270759.patch.9c5510f3cf39@nixpkgs.nixlore.dev>
In-Reply-To: <270759@nixpkgs.nixlore.dev>
References: <270759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270759/commits/9c5510f3cf396f9544da128a005bdcb9cfd49471
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpatch/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
index a3ca6685147d..ad424ee720af 100644
--- a/pkgs/build-support/fetchpatch/default.nix
+++ b/pkgs/build-support/fetchpatch/default.nix
@@ -6,6 +6,13 @@
 
 { lib, fetchurl, patchutils }:
 
+let
+  handledArgs = [
+    "relative" "stripLen" "decode" "extraPrefix" "excludes" "includes" "revert"
+    "postFetch"
+  ];
+in
+
 { relative ? null
 , stripLen ? 0
 , decode ? "cat" # custom command to decode patch e.g. base64 -d
@@ -87,7 +94,4 @@ fetchurl ({
     ${patchutils}/bin/interdiff "$out" /dev/null > "$tmpfile"
     mv "$tmpfile" "$out"
   '' + postFetch;
-} // builtins.removeAttrs args [
-  "relative" "stripLen" "decode" "extraPrefix" "excludes" "includes" "revert"
-  "postFetch"
-])
+} // builtins.removeAttrs args handledArgs)
