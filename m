From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] pkgs/top-level/release-outpaths.nix: add includeBroken parameter
Date: Thu, 23 Nov 2023 02:45:12 +0000
Message-ID: <269356.patch.6e25b3f37c7c@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356/commits/6e25b3f37c7c410236bacf122d55cf870b98c707
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-outpaths.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-outpaths.nix b/pkgs/top-level/release-outpaths.nix
index fa2eb12d9e77..0967ea74b527 100644
--- a/pkgs/top-level/release-outpaths.nix
+++ b/pkgs/top-level/release-outpaths.nix
@@ -5,6 +5,7 @@
 # Vendored from:
 #   https://raw.githubusercontent.com/NixOS/ofborg/74f38efa7ef6f0e8e71ec3bfc675ae4fb57d7491/ofborg/src/outpaths.nix
 { checkMeta
+, includeBroken ? true  # set this to false to exclude meta.broken packages from the output
 , path ? ./../..
 
 # used by pkgs/top-level/release-attrnames-superset.nix
@@ -32,7 +33,7 @@ let
       nixpkgsArgs = {
         config = {
           allowAliases = false;
-          allowBroken = true;
+          allowBroken = includeBroken;
           allowUnfree = true;
           allowInsecurePredicate = x: true;
           checkMeta = checkMeta;
@@ -46,6 +47,8 @@ let
             in
             if builtins.elem reason fatalErrors
             then abort errormsg
+            else if !includeBroken && builtins.elem reason [ "broken" ]
+            then throw "broken"
             else true;
 
           inHydra = true;
