From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "nixos/lib/testing: fix network module"
Date: Sun, 08 Jun 2025 18:43:42 +0000
Message-ID: <415085.patch.7c873c2d00b7@nixpkgs.nixlore.dev>
In-Reply-To: <415085@nixpkgs.nixlore.dev>
References: <415085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415085/commits/7c873c2d00b7986f6d5ce342e201112dcf81ae55
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 35fb55d21b14456e25e677be57ca99d6ae031acf.
---
 nixos/lib/testing/network.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index ce019bf27b4d..2a188e480ecb 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -13,7 +13,6 @@ let
     nameValuePair
     optionalAttrs
     optionalString
-    optionals
     range
     toLower
     types
@@ -96,18 +95,16 @@ let
           name: config:
           let
             hostnames =
-              [
-                "${config.networking.hostName}"
-              ]
-              ++ optionals (config.networking.domain != null) [
-                "${config.networking.hostName}.${config.networking.domain}"
-              ];
+              optionalString (
+                config.networking.domain != null
+              ) "${config.networking.hostName}.${config.networking.domain} "
+              + "${config.networking.hostName}\n";
           in
           optionalAttrs (config.networking.primaryIPAddress != "") {
-            "${config.networking.primaryIPAddress}" = hostnames;
+            "${config.networking.primaryIPAddress}" = [ hostnames ];
           }
           // optionalAttrs (config.networking.primaryIPv6Address != "") {
-            "${config.networking.primaryIPv6Address}" = hostnames;
+            "${config.networking.primaryIPv6Address}" = [ hostnames ];
           }
         ) nodes;
 
