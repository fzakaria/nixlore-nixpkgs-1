From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.chooseDevOutputs: Remove needless function wrapping
Date: Sun, 03 Mar 2024 03:03:32 +0000
Message-ID: <292934.patch.3ee9d185f387@nixpkgs.nixlore.dev>
In-Reply-To: <292934@nixpkgs.nixlore.dev>
References: <292934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292934/commits/3ee9d185f3879a11ce5e3a7b83cee5135b97c532
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Returning the partially applied `map getDev` is the same as `drvs: map getDev drvs`.
---
 lib/attrsets.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 4f7d795c397f..f470c9a9278d 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1138,10 +1138,7 @@ rec {
    Type: chooseDevOutputs :: [Derivation] -> [String]
 
   */
-  chooseDevOutputs =
-    # List of packages to pick `dev` outputs from
-    drvs:
-    builtins.map getDev drvs;
+  chooseDevOutputs = builtins.map getDev;
 
   /* Make various Nix tools consider the contents of the resulting
      attribute set when looking for what to build, find, etc.
