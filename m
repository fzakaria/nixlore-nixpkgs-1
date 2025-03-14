From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] lib.cmakeOptionType: support list
Date: Fri, 14 Mar 2025 17:16:04 +0000
Message-ID: <389873.patch.b26e122b1483@nixpkgs.nixlore.dev>
In-Reply-To: <389873@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873/commits/b26e122b14835d2b329bdf462889ecd8479db62b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 7ee459f5b443..1452995fbce7 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1849,7 +1849,7 @@ rec {
     : The type of the feature to be set, as described in
       https://cmake.org/cmake/help/latest/command/set.html
       the possible values (case insensitive) are:
-      BOOL FILEPATH PATH STRING INTERNAL
+      BOOL FILEPATH PATH STRING INTERNAL LIST
 
     `value`
     : The desired value
@@ -1872,7 +1872,7 @@ rec {
     :::
   */
   cmakeOptionType = let
-    types = [ "BOOL" "FILEPATH" "PATH" "STRING" "INTERNAL" ];
+    types = [ "BOOL" "FILEPATH" "PATH" "STRING" "INTERNAL" "LIST" ];
   in type: feature: value:
     assert (elem (toUpper type) types);
     assert (isString feature);
