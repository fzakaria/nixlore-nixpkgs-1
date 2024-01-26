From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] feat: Include "rfc0169Renamed" into makeOverridable
Date: Fri, 26 Jan 2024 21:24:22 +0000
Message-ID: <284107.patch.a1415d3f4115@nixpkgs.nixlore.dev>
In-Reply-To: <284107@nixpkgs.nixlore.dev>
References: <284107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284107/commits/a1415d3f41152a71a7f7ade93d8e503f92825d7d
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 0b5cad71fddf..64571d482ea2 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -7,7 +7,7 @@ let
     functionArgs isFunction mirrorFunctionArgs isAttrs setFunctionArgs
     optionalAttrs attrNames filter elemAt concatStringsSep sortOn take length
     filterAttrs optionalString flip pathIsDirectory head pipe isDerivation listToAttrs
-    mapAttrs seq flatten deepSeq warnIf isInOldestRelease extends
+    mapAttrs seq flatten deepSeq warnIf isInOldestRelease extends rfc0169Renamed
     ;
   inherit (lib.strings) levenshtein levenshteinAtMost;
 
@@ -107,7 +107,7 @@ rec {
     in
       if isAttrs result then
         result // {
-          override = overrideArgs;
+          override = rfc0169Renamed overrideArgs;
           overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
           ${if result ? overrideAttrs then "overrideAttrs" else null} = fdrv:
             overrideResult (x: x.overrideAttrs fdrv);
@@ -115,7 +115,7 @@ rec {
       else if isFunction result then
         # Transform the result into a functor while propagating its arguments
         setFunctionArgs result (functionArgs result) // {
-          override = overrideArgs;
+          override = rfc0169Renamed overrideArgs;
         }
       else result);
 
