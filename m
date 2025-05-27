From: "Louis Opter" <louis@opter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs.writers.writeNginxConfig: revert back to nginx-config-formatter
Date: Tue, 27 May 2025 01:25:26 +0000
Message-ID: <411275.patch.3b8c0e9563cb@nixpkgs.nixlore.dev>
In-Reply-To: <411275@nixpkgs.nixlore.dev>
References: <411275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411275/commits/3b8c0e9563cbaaee71e696e09540c492db51b1de
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically a revert of #59181, enabled by
[slomkowski/nginx-config-formatter#16] being fixed.

This also moves from `runCommandLocal` to `runCommand`, since `gixy` and
`nginx-config-formatter` both depend on Python which is not a trival
dependency.

[slomkowski/nginx-config-formatter#16]: https://github.com/slomkowski/nginx-config-formatter/issues/16
---
 pkgs/build-support/writers/scripts.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index a1befd9aae6e..062a9dcf5d1a 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1,6 +1,5 @@
 {
   buildPackages,
-  gixy,
   lib,
   libiconv,
   makeBinaryWrapper,
@@ -1088,25 +1087,20 @@ rec {
   */
   writeJSBin = name: writeJS "/bin/${name}";
 
-  awkFormatNginx = builtins.toFile "awkFormat-nginx.awk" ''
-    awk -f
-    {sub(/^[ \t]+/,"");idx=0}
-    /\{/{ctx++;idx=1}
-    /\}/{ctx--}
-    {id="";for(i=idx;i<ctx;i++)id=sprintf("%s%s", id, "\t");printf "%s%s\n", id, $0}
-  '';
-
   writeNginxConfig =
     name: text:
-    pkgs.runCommandLocal name
+    pkgs.runCommand name
       {
         inherit text;
         passAsFile = [ "text" ];
-        nativeBuildInputs = [ gixy ];
+        nativeBuildInputs = with pkgs; [
+          gixy
+          gnused
+          nginx-config-formatter
+        ];
       } # sh
       ''
-        # nginx-config-formatter has an error - https://github.com/1connect/nginx-config-formatter/issues/16
-        awk -f ${awkFormatNginx} "$textPath" | sed '/^\s*$/d' > $out
+        nginxfmt - < "$textPath" | sed '/^$/d' > $out
         gixy $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
       '';
 
