From: "cinereal" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] lib/contracts: route file-secrets behaviorTest through want
Date: Fri, 03 Apr 2026 16:53:40 +0000
Message-ID: <506343.patch.27fe10ee0530@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/27fe10ee053058f412b374af805f829d63e65e1e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `behaviorTest` framework used to write directly to the provider
option at a caller-supplied `providerRoot`. That bypassed the
canonical consumer `want` flow and made the test machinery hostile
to the leaf-priority handling that `nestedAttrsOf` performs on
provider-side instances.

Switch the framework to declare its request at
`contracts.fileSecrets.want.<wantPath>.request` (a normal consumer
write) and read the resolved result back from
`contracts.fileSecrets.results.<wantPath>`. Callers now pass a
`wantPath` rooted under `want`, not the full provider-option path.

Assisted-by: Claude:claude-opus-4-7[1m]
---
 lib/contracts/definitions/file-secrets.nix | 25 ++++++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
index 2d2c1844296f..33a50cc8860a 100644
--- a/lib/contracts/definitions/file-secrets.nix
+++ b/lib/contracts/definitions/file-secrets.nix
@@ -56,7 +56,7 @@ in
   behaviorTest =
     {
       name,
-      providerRoot,
+      wantPath,
       extraModules ? [ ],
     }:
     {
@@ -89,11 +89,15 @@ in
           };
 
           config = lib.mkMerge [
-            (lib.setAttrByPath providerRoot {
-              request = {
-                inherit (config.test) owner group mode;
-              };
-            })
+            (lib.setAttrByPath (
+              [
+                "contracts"
+                "fileSecrets"
+                "want"
+              ]
+              ++ wantPath
+              ++ [ "request" ]
+            ) { inherit (config.test) owner group mode; })
             (lib.mkIf (config.test.owner != "root") {
               users.users.${config.test.owner}.isNormalUser = true;
             })
@@ -107,7 +111,14 @@ in
         { nodes, ... }:
         let
           cfg = nodes.machine;
-          inherit (lib.getAttrFromPath providerRoot nodes.machine) result;
+          result = lib.getAttrFromPath (
+            [
+              "contracts"
+              "fileSecrets"
+              "results"
+            ]
+            ++ wantPath
+          ) nodes.machine;
         in
         ''
           owner = machine.succeed("stat -c '%U' ${result.path}").strip()
