From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/testing: fix network module
Date: Sun, 08 Jun 2025 08:49:32 +0000
Message-ID: <414953.patch.35fb55d21b14@nixpkgs.nixlore.dev>
In-Reply-To: <414953@nixpkgs.nixlore.dev>
References: <414953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414953/commits/35fb55d21b14456e25e677be57ca99d6ae031acf
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes acme tests.

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/lib/testing/network.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index 2a188e480ecb..ce019bf27b4d 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -13,6 +13,7 @@ let
     nameValuePair
     optionalAttrs
     optionalString
+    optionals
     range
     toLower
     types
@@ -95,16 +96,18 @@ let
           name: config:
           let
             hostnames =
-              optionalString (
-                config.networking.domain != null
-              ) "${config.networking.hostName}.${config.networking.domain} "
-              + "${config.networking.hostName}\n";
+              [
+                "${config.networking.hostName}"
+              ]
+              ++ optionals (config.networking.domain != null) [
+                "${config.networking.hostName}.${config.networking.domain}"
+              ];
           in
           optionalAttrs (config.networking.primaryIPAddress != "") {
-            "${config.networking.primaryIPAddress}" = [ hostnames ];
+            "${config.networking.primaryIPAddress}" = hostnames;
           }
           // optionalAttrs (config.networking.primaryIPv6Address != "") {
-            "${config.networking.primaryIPv6Address}" = [ hostnames ];
+            "${config.networking.primaryIPv6Address}" = hostnames;
           }
         ) nodes;
 
