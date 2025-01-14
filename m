From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level/release-attrpaths-superset.nix: Add attrpath to error context
Date: Tue, 14 Jan 2025 08:29:10 +0000
Message-ID: <373669.patch.205299ea838d@nixpkgs.nixlore.dev>
In-Reply-To: <373669@nixpkgs.nixlore.dev>
References: <373669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373669/commits/205299ea838d85b215aa25fe6172ce5a10ee66d5
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-attrpaths-superset.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index 9a89062bd174..968ca142ecf7 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -150,10 +150,14 @@ let
           lib.pipe value [
             (builtins.mapAttrs (
               name: value:
-              if excluded-attrnames-at-any-depth.${name} or false then
-                [ ]
-              else
-                (justAttrNames (path ++ [ name ]) value)
+              builtins.addErrorContext
+                "while evaluating package set attribute path '${lib.showAttrPath (path ++ [ name ])}'"
+                (
+                  if excluded-attrnames-at-any-depth.${name} or false then
+                    [ ]
+                  else
+                    (justAttrNames (path ++ [ name ]) value)
+                )
             ))
             builtins.attrValues
             builtins.concatLists
